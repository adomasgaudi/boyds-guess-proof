import AnalyticTools.SchurFunctions.HeadCost
import AnalyticTools.MahlerMeasure.Scaled
import AnalyticTools.MahlerMeasure.ScaledEnergy
import Boyd.Wedge.Constant
import AnalyticTools.MahlerMeasure.ScaledClosed
import AnalyticTools.SchurFunctions.Weighted

open AnalyticTools

namespace BoydClean.Nine

open Finset PowerSeries
open scoped Polynomial Topology

noncomputable section

def trace (P : ℤ[X]) (i : ℕ) : ℝ :=
  ((rts P).map (fun a => a ^ i)).sum.re

def h (P : ℤ[X]) (r : ℝ) (m i : ℕ) : ℝ :=
  (r ^ i - (r ^ i)⁻¹) * trace P i / m
