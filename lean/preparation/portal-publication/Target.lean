import Mathlib

def benfieldLippardMinusOneFib (a : ℤ) : ℕ → ℤ
  | 0 => 0
  | 1 => 1
  | n + 2 => a * benfieldLippardMinusOneFib a (n + 1) - benfieldLippardMinusOneFib a n

def benfieldLippardReturns (a : ℤ) (modulus period : ℕ) : Prop :=
  (benfieldLippardMinusOneFib a period : ZMod modulus) = 0 ∧
    (benfieldLippardMinusOneFib a (period + 1) : ZMod modulus) = 1

def benfieldLippardLeastPeriod (a : ℤ) (modulus period : ℕ) : Prop :=
  0 < period ∧ benfieldLippardReturns a modulus period ∧
    ∀ other : ℕ, 0 < other → benfieldLippardReturns a modulus other → period ≤ other

def benfieldLippardZeroCount (a : ℤ) (modulus period : ℕ) : ℕ :=
  ((Finset.range period).filter fun n => (benfieldLippardMinusOneFib a n : ZMod modulus) = 0).card

/-- The four cells of Table 8 in Conjecture 5.2. -/
def wishpool_target_prop : Prop :=
  ∀ (a : ℤ) (m n periodM periodN periodLcm : ℕ),
    1 < m → 1 < n →
    benfieldLippardLeastPeriod a m periodM →
    benfieldLippardLeastPeriod a n periodN →
    benfieldLippardLeastPeriod a (Nat.lcm m n) periodLcm →
    let orderM := benfieldLippardZeroCount a m periodM
    let orderN := benfieldLippardZeroCount a n periodN
    let orderLcm := benfieldLippardZeroCount a (Nat.lcm m n) periodLcm
    ((orderM = 1 ∧ orderN = 1) → orderLcm = 1) ∧
    ((orderM = 1 ∧ orderN = 2) → orderLcm = 2) ∧
    ((orderM = 2 ∧ orderN = 1) → orderLcm = 2) ∧
    ((orderM = 2 ∧ orderN = 2) → orderLcm = 2)
