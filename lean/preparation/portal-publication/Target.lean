import Mathlib

-- The group count follows the definition in Formal Conjectures, Erdős Problem 1160.
-- Copyright 2026 The Formal Conjectures Authors. SPDX-License-Identifier: Apache-2.0

def wishpool_target_prop : Prop :=
  let g : ℕ → ℕ := fun n =>
    (Quotient.mk (CategoryTheory.isIsomorphicSetoid FiniteGrp.{0}) ''
      {G : FiniteGrp.{0} | Nat.card G = n}).ncard
  ∀ n m : ℕ, 0 < n → n ≤ 2 ^ m → g n ≤ g (2 ^ m)
