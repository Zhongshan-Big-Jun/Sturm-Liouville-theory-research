import Mathlib.Data.Nat.Factorial.Basic

namespace BVE.Gap

def scale : Int := 10^24

structure Box where
  lo : Int
  hi : Int

def point (a : Int) : Box := ⟨a,a⟩

def sub (u v : Box) : Box := ⟨u.lo - v.hi, u.hi - v.lo⟩

def add (u v : Box) : Box := ⟨u.lo + v.lo, u.hi + v.hi⟩

def quotOut (u : Box) (d : Int) : Box :=
  ⟨u.lo / d, -((-u.hi) / d)⟩

def mul (u v : Box) : Box :=
  let a := u.lo * v.lo
  let b := u.lo * v.hi
  let c := u.hi * v.lo
  let d := u.hi * v.hi
  quotOut ⟨min (min a b) (min c d), max (max a b) (max c d)⟩ scale

def horner (z : Box) (i : Int) : Nat → Box → Box
  | 0, b => b
  | j+1, b =>
    let k : Int := 2*(j+1 : Nat) + i
    horner z i j (sub (point scale) (quotOut (mul z b) (k*(k-1))))

def trig (z : Box) (i : Int) : Box :=
  add (horner z i 13 (point scale)) ⟨-20,20⟩

def ends : List Int :=
  [28928029810,79596549091,108033384727,160649198550,189018426726,241903480471,
   270257666724,323202644555,351553166747,404512702762,432862325563,485825274340,500000000000]

def sign (u : Box) : Int := if u.lo > 0 then 1 else if u.hi < 0 then -1 else 0

structure State where
  last : Int
  rho : Int
  y : Box
  v : Box
  signs : List Int
  valid : Bool

def step (lam : Box) (a : State) (t : Int) : State :=
  let h := point ((t-a.last)*10^12)
  let w := mul (point (a.rho*scale)) lam
  let z := mul w (mul h h)
  let c := trig z 0
  let b := mul h (trig z 1)
  let y := add (mul c a.y) (mul b a.v)
  let v := sub (mul c a.v) (mul (mul w b) a.y)
  ⟨t, 5-a.rho, y, v, a.signs ++ [sign y],
    a.valid && decide (a.last < t ∧ 0 < z.lo ∧ z.lo ≤ z.hi ∧ z.hi < 3*scale)⟩

def shoot (L H : Int) : State :=
  ends.foldl (step ⟨L*10^15,H*10^15⟩) ⟨0,4,point 0,point scale,[],true⟩

def row (L H : Int) (sy : List Int) (sv : Int) : Bool :=
  let r := shoot L H
  r.valid && (r.last == 500000000000) && (r.signs == sy) && (sign r.v == sv)

def d : Int := 802273868471
def n : Int := 802529802070

def dd : List Int := [1,1,-1,-1,1,1,-1,-1,1,1,-1,-1]
def dn : List Int := [1,-1,-1,1,1,-1,-1,1,1,-1,-1,1]

def tableau : Bool :=
  row d d (dd ++ [-1]) 1 && row (d+1) (d+1) (dd ++ [1]) 1 &&
  row d (d+1) (dd ++ [0]) 1 &&
  row n n (dn ++ [1]) 1 && row (n+1) (n+1) (dn ++ [1]) (-1) &&
  row n (n+1) (dn ++ [1]) 0

set_option maxRecDepth 10000 in
theorem certificate : BVE.Gap.tableau = true ∧
    3^14 * BVE.Gap.scale < 20 * (Nat.factorial 28 : Int) ∧
    BVE.Gap.n + 1 - BVE.Gap.d = 255933600 ∧ (255933600 : Int) < 255938260 := by
  decide +kernel

end BVE.Gap
