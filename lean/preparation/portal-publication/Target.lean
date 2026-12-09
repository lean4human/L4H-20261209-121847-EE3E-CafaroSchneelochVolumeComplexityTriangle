import Mathlib.Analysis.Calculus.ContDiff.Deriv
import Mathlib.Analysis.Matrix.Normed
import Mathlib.Analysis.SpecialFunctions.Complex.Arg
import Mathlib.Analysis.SpecialFunctions.Integrals.Basic
import Mathlib.LinearAlgebra.Matrix.Hermitian

open Filter Set MeasureTheory
open scoped BigOperators Interval Real Topology Matrix Matrix.Norms.Elementwise ComplexConjugate

/-- The Fubini–Study area density in the Bloch polar chart, as in equation (8). -/
noncomputable def CafaroSchneelochTriangle.fsDensity (θ : ℝ) : ℝ :=
  Real.sqrt (Real.sin θ ^ 2 / 16)

/-- The area of a coordinate rectangle with ordered bounds. -/
noncomputable def CafaroSchneelochTriangle.rectangleArea
    (θlo θhi φlo φhi : ℝ) : ℝ :=
  ∫ θ in θlo..θhi, (∫ _φ in φlo..φhi, CafaroSchneelochTriangle.fsDensity θ)

/-- Equation (9), with the corner at the start of the segment. -/
noncomputable def CafaroSchneelochTriangle.instantaneousArea
    (θ φ : ℝ → ℝ) (a t : ℝ) : ℝ :=
  CafaroSchneelochTriangle.rectangleArea
    (min (θ a) (θ t)) (max (θ a) (θ t)) (min (φ a) (φ t)) (max (φ a) (φ t))

def CafaroSchneelochTriangle.coordinateRange (f : ℝ → ℝ) (a b : ℝ) : Set ℝ :=
  f '' Icc a b

/-- Equations (11)–(13), using the lower and upper bounds of each coordinate range. -/
noncomputable def CafaroSchneelochTriangle.maximumArea (θ φ : ℝ → ℝ) (a b : ℝ) : ℝ :=
  CafaroSchneelochTriangle.rectangleArea
    (sInf (CafaroSchneelochTriangle.coordinateRange θ a b))
    (sSup (CafaroSchneelochTriangle.coordinateRange θ a b))
    (sInf (CafaroSchneelochTriangle.coordinateRange φ a b))
    (sSup (CafaroSchneelochTriangle.coordinateRange φ a b))

/-- The time average in equation (6), with the start reset for each segment. -/
noncomputable def CafaroSchneelochTriangle.meanArea (θ φ : ℝ → ℝ) (a b : ℝ) : ℝ :=
  (∫ t in a..b, CafaroSchneelochTriangle.instantaneousArea θ φ a t) / (b - a)

/-- The fraction of available area left unexplored, as in equation (1). -/
noncomputable def CafaroSchneelochTriangle.volumeComplexity
    (θ φ : ℝ → ℝ) (a b : ℝ) : ℝ :=
  (CafaroSchneelochTriangle.maximumArea θ φ a b - CafaroSchneelochTriangle.meanArea θ φ a b) /
    CafaroSchneelochTriangle.maximumArea θ φ a b

def CafaroSchneelochTriangle.VariesOn (f : ℝ → ℝ) (a b : ℝ) : Prop :=
  ∃ x ∈ Icc a b, ∃ y ∈ Icc a b, f x ≠ f y

def CafaroSchneelochTriangle.SegmentAdmissible (θ φ : ℝ → ℝ) (a b : ℝ) : Prop :=
  CafaroSchneelochTriangle.VariesOn θ a b ∧ CafaroSchneelochTriangle.VariesOn φ a b ∧
    0 < CafaroSchneelochTriangle.maximumArea θ φ a b

/-- Normalized vectors represent the same ray when they differ by a unit complex scalar. -/
def CafaroSchneelochTriangle.DistinctRays (v w : Fin 2 → ℂ) : Prop :=
  ∀ z : ℂ, ‖z‖ = 1 → v ≠ z • w

/-- A normalized Schrödinger evolution in the two-coordinate chart of equation (3). -/
def CafaroSchneelochTriangle.ChartEvolution (state : ℝ → Fin 2 → ℂ)
    (ham : ℝ → Matrix (Fin 2) (Fin 2) ℂ) (θ φ : ℝ → ℝ) : Prop :=
  ContDiff ℝ 1 state ∧ Continuous ham ∧ ∀ t : ℝ,
    (ham t).IsHermitian ∧ HasDerivAt state (deriv state t) t ∧
    Complex.I • deriv state t = (ham t).mulVec (state t) ∧
    (∑ i : Fin 2, ‖state t i‖ ^ 2) = 1 ∧
    2 * Real.arctan (‖state t 1‖ / ‖state t 0‖) = θ t ∧
    (state t 1).arg - (state t 0).arg = φ t ∧
    θ t ∈ Ioo 0 Real.pi ∧ φ t ∈ Ico 0 (2 * Real.pi)

open CafaroSchneelochTriangle in
/-- The universal triangle inequality on successive segments in the regular chart. -/
def wishpool_target_prop : Prop :=
  ∀ (state : ℝ → Fin 2 → ℂ) (ham : ℝ → Matrix (Fin 2) (Fin 2) ℂ) (θ φ : ℝ → ℝ),
    ChartEvolution state ham θ φ → ∀ a b c : ℝ, a < b → b < c →
    DistinctRays (state a) (state b) → DistinctRays (state b) (state c) →
    DistinctRays (state a) (state c) →
    SegmentAdmissible θ φ a b → SegmentAdmissible θ φ b c → SegmentAdmissible θ φ a c →
    volumeComplexity θ φ a c ≤ volumeComplexity θ φ a b + volumeComplexity θ φ b c
