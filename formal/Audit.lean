import Main
import Well
import Repairs
import Gap

/- Run from repository root after lake build: lake env lean formal/Audit.lean -/
#print axioms BVE.b2
#print axioms BVE.Well.counterexample
#print axioms BVE.repairs
#print axioms BVE.Gap.certificate
