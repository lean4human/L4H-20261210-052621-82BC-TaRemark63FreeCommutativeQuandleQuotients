import Mathlib

open scoped Quandles

-- Coordinate models for D(1) and D(3) in Ta's Remark 6.3.
abbrev TaQuotientD1 := ZMod 3 × ZMod 3 × ZMod 3 × ZMod 3
abbrev TaQuotientD3 := ZMod 3 × ZMod 3 × ZMod 9

private def taQuotientLoop1 (x y : TaQuotientD1) : TaQuotientD1 :=
  (x.1 + y.1 + (x.2.1 * y.2.2.1 - x.2.2.1 * y.2.1) * (x.2.2.2 - y.2.2.2),
    x.2.1 + y.2.1, x.2.2.1 + y.2.2.1, x.2.2.2 + y.2.2.2)

private def taQuotientScale1 (m : ZMod 3) (x : TaQuotientD1) : TaQuotientD1 :=
  (m * x.1, m * x.2.1, m * x.2.2.1, m * x.2.2.2)

def taQuotientOp1 (x y : TaQuotientD1) : TaQuotientD1 :=
  taQuotientLoop1 (taQuotientScale1 (-1) x) (taQuotientScale1 (-1) y)

private def taQuotientLoop3 (x y : TaQuotientD3) : TaQuotientD3 :=
  (x.1 + y.1, x.2.1 + y.2.1,
    x.2.2 + y.2.2 + 3 * ((x.1.val : ZMod 9) * (y.2.1.val : ZMod 9) -
      (x.2.1.val : ZMod 9) * (y.1.val : ZMod 9)) * (x.2.2 - y.2.2))

private def taQuotientScale3 (x : TaQuotientD3) : TaQuotientD3 :=
  (5 * x.1, 5 * x.2.1, 5 * x.2.2)

def taQuotientOp3 (x y : TaQuotientD3) : TaQuotientD3 :=
  taQuotientLoop3 (taQuotientScale3 x) (taQuotientScale3 y)

/-- The freeness condition for a commutative quandle with generators indexed by X. -/
def TaQuotientIsFreeCommutative (X F : Type) [Quandle F] (of : X → F) : Prop :=
  (∀ x y : F, x ◃ y = y ◃ x) ∧
  ∀ (Q : Type) [Quandle Q], (∀ x y : Q, x ◃ y = y ◃ x) →
    ∀ v : X → Q, ∃! h : F →◃ Q, ∀ x, h (of x) = v x

/-- Both named quandles are quotients for every finite rank at least four. -/
def wishpool_target_prop : Prop :=
  ∀ (X : Type) [Fintype X], 4 ≤ Fintype.card X →
    ∃ (F : Type) (quandleF : Quandle F) (of : X → F),
      letI : Quandle F := quandleF
      TaQuotientIsFreeCommutative X F of ∧
        (∃ f : F → TaQuotientD1,
          Function.Surjective f ∧ ∀ x y : F, f (x ◃ y) = taQuotientOp1 (f x) (f y)) ∧
        (∃ f : F → TaQuotientD3,
          Function.Surjective f ∧ ∀ x y : F, f (x ◃ y) = taQuotientOp3 (f x) (f y))
