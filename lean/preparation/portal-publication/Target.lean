import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Basic.Complex.Basic
import Mathlib.Data.Fintype.Perm

open scoped BigOperators

/-- Spin vectors in the tensor-product basis indexed by spin configurations. -/
abbrev EncisoChain.SpinState (N n : ℕ) := (Fin N → Fin n) → ℂ

/-- The increasing sites of the cyclic chain, as in equations (6) and (10). -/
def EncisoChain.Sites {N : ℕ} [NeZero N] (ξ : Fin N → ℝ) : Prop :=
  StrictMono ξ ∧ ∀ i : Fin N,
    ξ i = (ξ i - ξ (i - 1))⁻¹ + (ξ i - ξ (i + 1))⁻¹

/-- Move the spin of site `i` to site `σ i`. -/
def EncisoChain.permute {N n : ℕ} (σ : Equiv.Perm (Fin N))
    (s : EncisoChain.SpinState N n) : EncisoChain.SpinState N n :=
  fun w => s (w ∘ σ)

/-- The Hamiltonian of equation (5), acting on spin amplitudes. -/
noncomputable def EncisoChain.hamiltonian {N n : ℕ} [NeZero N] (ξ : Fin N → ℝ)
    (v : EncisoChain.SpinState N n) : EncisoChain.SpinState N n :=
  fun w => ∑ i : Fin N,
    Complex.ofReal (((ξ i - ξ (i + 1)) ^ 2)⁻¹) *
      (v w - EncisoChain.permute (Equiv.swap i (i + 1)) v w)

/-- Simultaneous symmetrization of a coordinate weight and a spin vector.
The weight at `σ` uses coordinates at the sites to which `σ` moves the spins. -/
noncomputable def EncisoChain.symmetrize {N n : ℕ}
    (weight : Equiv.Perm (Fin N) → ℂ) (s : EncisoChain.SpinState N n) :
    EncisoChain.SpinState N n :=
  fun w => (N.factorial : ℂ)⁻¹ *
    ∑ σ : Equiv.Perm (Fin N), weight σ * EncisoChain.permute σ s w

/-- The coefficient of the unordered pair monomial `x_i x_j` in (35),
for distinct `i` and `j`. -/
noncomputable def EncisoChain.pairCoefficient {N n : ℕ} [NeZero N]
    (i j : Fin N) (s : EncisoChain.SpinState N n) : EncisoChain.SpinState N n :=
  EncisoChain.symmetrize
    (fun σ => if (σ 0 = i ∧ σ 1 = j) ∨ (σ 0 = j ∧ σ 1 = i) then 1 else 0) s

/-- The Σ′ condition of (35) on the cyclic adjacent pair coefficients. -/
def EncisoChain.inSigmaPrime {N n : ℕ} [NeZero N]
    (s : EncisoChain.SpinState N n) : Prop :=
  let t := ∑ i : Fin N, EncisoChain.pairCoefficient i (i + 1) s
  ∀ σ : Equiv.Perm (Fin N), EncisoChain.permute σ t = t

/-- The four maps of (42a)–(42d), including the weights of (36)–(37). -/
noncomputable def EncisoChain.phi {N n : ℕ} [NeZero N]
    (ξ : Fin N → ℝ) (k : Fin 4) (s : EncisoChain.SpinState N n) :
    EncisoChain.SpinState N n :=
  EncisoChain.symmetrize (fun σ =>
    let x := ξ (σ 0)
    let y := ξ (σ 1)
    Complex.ofReal (match k.val with
      | 0 => 1
      | 1 => x
      | 2 => x ^ 2 + ((N : ℝ) - 1) * x * y
      | _ => x * y * (x - y) + 2 * x)) s

/-- Enciso–Finkel–González-López–Rodríguez, arXiv:0704.3046v1,
§3.1, conjecture 3. Every integer-energy eigenvector is in the
corresponding image in (42), with the seed restrictions on p. 15. -/
def wishpool_target_prop : Prop :=
  ∀ (N n : ℕ) [NeZero N], 2 ≤ N → N ≠ 3 → N ≠ 4 → 0 < n →
    ∀ (ξ : Fin N → ℝ), EncisoChain.Sites ξ →
      ∀ (e : ℤ) (v : EncisoChain.SpinState N n), v ≠ 0 →
        EncisoChain.hamiltonian ξ v = (e : ℂ) • v →
        ∃ (k : Fin 4) (s : EncisoChain.SpinState N n),
          e = (k.val : ℤ) ∧
          EncisoChain.phi ξ k s = v ∧
          (k = 2 → EncisoChain.inSigmaPrime s ∧
            EncisoChain.permute (Equiv.swap (0 : Fin N) 1) s = s) ∧
          (k = 3 → EncisoChain.permute (Equiv.swap (0 : Fin N) 1) s = -s)
