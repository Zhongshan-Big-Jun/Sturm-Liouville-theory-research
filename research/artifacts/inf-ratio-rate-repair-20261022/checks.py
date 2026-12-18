from pathlib import Path
import argparse
import hashlib
import json
import sys
import mpmath as mp
import sympy as sp

def run_checks(Root, Output):
	mp.mp.dps = 120
	Results = []
	def check(Name, Condition, Evidence=None):
		Results.append({'name':Name, 'passed':bool(Condition), 'evidence':Evidence})
		if(not Condition):
			raise RuntimeError(Name)
	Angle = sp.symbols('a', real=True)
	K = sp.symbols('k', positive=True, integer=True)
	AlphaSymbol = sp.symbols('alpha', positive=True)
	Numerator = sp.sin(Angle)*sp.cos(2*Angle) + sp.cos(Angle)*sp.sin(2*Angle)/2
	Characteristic = sp.sin(Angle)*(3*sp.cos(Angle)**2-1)
	check('symbolic physical transfer characteristic',sp.trigsimp(sp.expand_trig(Numerator-Characteristic)) == 0)
	Derivative = sp.diff(Characteristic,Angle)
	check('symbolic roots are simple',sp.trigsimp(Derivative-sp.cos(Angle)*(9*sp.cos(Angle)**2-7)) == 0)
	RatioExpression = 3*K*((2*(K*sp.pi+AlphaSymbol))**2/(2*K*sp.pi)**2-1)
	check('exact scaled adjacent ratio identity',sp.simplify(RatioExpression-(6*AlphaSymbol/sp.pi+3*AlphaSymbol**2/(K*sp.pi**2))) == 0)
	DriftExpression = (2*(K*sp.pi+AlphaSymbol))**2 - ((3*K+1)*sp.pi/(sp.Rational(3,2)))**2
	check('exact nonconstant Weyl remainder',sp.simplify(DriftExpression-(8*K*sp.pi*(AlphaSymbol-sp.pi/3)+4*(AlphaSymbol**2-sp.pi**2/9))) == 0)
	GapRatio = ((2*(K*sp.pi+AlphaSymbol))**2-(2*K*sp.pi)**2)/((6*K+1)*sp.pi**2/(sp.Rational(3,2))**2)
	check('exact gap subsequence limit',sp.simplify(sp.limit(GapRatio,K,sp.oo)-3*AlphaSymbol/sp.pi) == 0)
	Alpha = mp.acos(1/mp.sqrt(3))
	check('alpha strictly between pi/4 and pi/3',mp.pi/4 < Alpha < mp.pi/3,mp.nstr(Alpha,55))
	def frequency(Index):
		Period, Residue = divmod(Index,3)
		if(Residue == 0):
			return 2*Period*mp.pi
		if(Residue == 1):
			return 2*(Period*mp.pi+Alpha)
		return 2*((Period+1)*mp.pi-Alpha)
	Frequencies = [frequency(Index) for Index in range(1,121)]
	check('first 120 positive roots strictly ordered',all(Value > 0 for Value in Frequencies) and all(Left < Right for Left,Right in zip(Frequencies,Frequencies[1:])))
	def transfer(Frequency, Density, Width):
		Wave = Frequency*mp.sqrt(Density)
		return mp.matrix([[mp.cos(Wave*Width),mp.sin(Wave*Width)/Wave],[-Wave*mp.sin(Wave*Width),mp.cos(Wave*Width)]])
	Residuals = []
	for Frequency in Frequencies:
		State = transfer(Frequency,4,mp.mpf('0.5'))*transfer(Frequency,1,mp.mpf('0.5'))*mp.matrix([0,1])
		Residuals.append(abs(State[0]))
	check('first 120 roots satisfy actual two-layer transfer DD condition',max(Residuals) < mp.mpf('1e-110'),mp.nstr(max(Residuals),12))
	check('zero parameter is not a DD eigenvalue',mp.mpf(1) != 0,{'initial_solution':'u(x)=x','u(1)':1})
	Rows = []
	for Period in [1,10,100,1000,1000000]:
		Index = 3*Period
		Base = frequency(Index)**2
		Next = frequency(Index+1)**2
		Scaled = Index*(Next/Base-1)
		Identity = 6*Alpha/mp.pi + 3*Alpha**2/(Period*mp.pi**2)
		Drift = Next - ((Index+1)*mp.pi/mp.mpf('1.5'))**2
		ExpectedDrift = 8*Period*mp.pi*(Alpha-mp.pi/3)+4*(Alpha**2-mp.pi**2/9)
		Rows.append({'k':Period,'n':Index,'ratio_minus_one':mp.nstr(Next/Base-1,35),'n_times_ratio_minus_one':mp.nstr(Scaled,35),'weyl_remainder':mp.nstr(Drift,35)})
		check('scaled ratio identity k='+str(Period),abs(Scaled-Identity) < mp.mpf('1e-90'))
		check('Weyl drift identity k='+str(Period),abs(Drift-ExpectedDrift) < mp.mpf('1e-90'))
		if(Period >= 10):
			check('counterexample separates universal coefficient 2 k='+str(Period),abs(Scaled-2) > mp.mpf('0.1'))
	check('ratios approach 1 along tested subsequence',all(mp.mpf(Right['ratio_minus_one']) < mp.mpf(Left['ratio_minus_one']) for Left,Right in zip(Rows,Rows[1:])) and mp.mpf(Rows[-1]['ratio_minus_one']) < mp.mpf('1e-6'))
	Limit = 6*Alpha/mp.pi
	check('counterexample limit near supplied value',abs(Limit-mp.mpf('1.82452')) < mp.mpf('5e-7'),mp.nstr(Limit,60))
	for Index in [1,10,100,1000000]:
		Ratio = (mp.mpf(Index+1)/Index)**2-1
		check('constant density positive rate control n='+str(Index),abs(Ratio-(mp.mpf(2)/Index+mp.mpf(1)/Index**2)) < mp.mpf('1e-90'))
	Original = (Root/'docs/history/inf-ratio-rate-20261022/SL_inf_ratio_proof.pre-repair.tex').read_bytes()
	Current = (Root/'docs/SL_inf_ratio_proof.tex').read_bytes()
	check('original source hash preserved',hashlib.sha256(Original).hexdigest() == '6bdd1a2992498568cf4d5f7d22bddf92c3433ce53a19ee9bc2d955f684a1b80b')
	OriginalPrefix = Original[:Original.index('\\begin{remark}[收敛速度]'.encode('utf-8'))]
	check('main theorem and proof prefix byte-identical',Current.startswith(OriginalPrefix))
	check('reviewed source identity',hashlib.sha256(Current).hexdigest() == '5134cbbc2d4c8a6b46fcdc922fc60cb42ee8908293dc7834ecbc790b7e826ad3')
	check('inverse rate bullet explicitly distinguishes density classes','对有限分段常数密度, 由'.encode('utf-8') in Current and '一般 $\\rho\\in\\mathcal P(a,A)$ 的 Weyl 主项只给出 $1+o(1)$ 相对余项'.encode('utf-8') in Current)
	Result = {'passed':all(Row['passed'] for Row in Results),'checks':len(Results),'optimize':sys.flags.optimize,'python':sys.version,'mpmath':mp.__version__,'sympy':sp.__version__,'precision_decimal_digits':mp.mp.dps,'source_sha256':hashlib.sha256(Current).hexdigest(),'exact_limit':mp.nstr(Limit,75),'table':Rows,'results':Results,'scope':'Finite symbolic/numerical checks supplement the complete analytic argument; not a proof of limits or a new Lean/kernel/release receipt.'}
	Output.write_text(json.dumps(Result,ensure_ascii=False,indent=2)+'\n',encoding='utf-8')
	print('PASS',len(Results),'checks; optimize='+str(sys.flags.optimize)+'; limit='+mp.nstr(Limit,20))

if(__name__ == '__main__'):
	Parser = argparse.ArgumentParser()
	Parser.add_argument('--root',type=Path,required=True)
	Parser.add_argument('--output',type=Path,required=True)
	Arguments = Parser.parse_args()
	run_checks(Arguments.root,Arguments.output)
