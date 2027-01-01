# Alternative methods for the final project

For your report you pick **one** step (interpolation, integration, differentiation or statistics), run it with
**two** methods, and compare them: the RMS error as the number of "iterations" grows, and the computing time.
This folder gives you ready-made methods to compare. You may use any method here, a MATLAB built-in, or another
method from the course, as long as you explain why it suits your data.

Copy the files you use into your team's repository (next to `project_main.m`). Every function has a help text:
`help integ_simpson13`. `demo_alternatives.m` shows the whole comparison on functions with a known answer and
saves the four figures `demo_*.png`: use it as the model for your Results. `test_alternatives.m` checks every
function.

| Step | Methods provided (file) | Built-in alternatives | "Iterations" for the RMS-error plot | Compare against | Timing notes |
|---|---|---|---|---|---|
| Interpolation (Lecture 12.2) | `interp_newton_dd(x, y, xq, order)` (Newton divided differences, order 1-3), `interp_cosine(x, y, xq)`, `interp_lanczos(x, y, xq, a)` (even spacing only) | `interp1(x, y, xq, 'linear')`, `'pchip'`, `'spline'` | the number of samples used: keep every 8th, 4th, 2nd, ... sample | **held-out samples**: leave some samples out, predict them, and compare with their measured values | `interp_newton_dd` loops over the query points, so it gets slower as you ask for more of them |
| Integration (Lecture 12.2) | `integ_trapezoid(x, y)` (uneven steps OK), `integ_simpson13(x, y)` (equal steps and an even number of segments) | `trapz`, `cumtrapz`, `integral` (for a formula) | the number of segments n: 2, 4, 8, ... (use every 2nd, 4th, ... sample of an even grid) | the exact integral if you have a model; otherwise your most refined result (the largest n) | both are fast; time many repeats (see the demo) |
| Differentiation (Lecture 13.1) | `deriv_forward(t, y)`, `deriv_backward(t, y)`, `deriv_central(t, y)` (uneven steps OK) | `diff`, `gradient` | the step h: halve it each time (use every 8th, 4th, 2nd, ... sample) | the exact derivative if you have a model; otherwise the result at the smallest step | noise grows as h shrinks: the error may fall, then rise again. Say where it turns |
| Statistics (Lecture 14.2) | `fit_exp_loglinear(t, c)` (one step), `fit_exp_nonlinear(t, c, p0)` (fminsearch; returns the RMS residual after every iteration), `bootstrap_mean(x, n_boot)` (returns the running mean after every resample) | `polyfit`, `ttest`, `ttest2`, `fminsearch`, `mean`/`std` | fminsearch iterations, or the number of bootstrap resamples | the RMS residual of the fit; for the bootstrap, the t-based interval mean ± t·s/√n | the log-linear fit is about 200 times faster than fminsearch here |

`rms_error(a, b)` gives sqrt(mean((a − b).²)) and skips NaN pairs.

## What the demo shows (MATLAB R2026b)

| Step | Method 1 | Method 2 | RMS error, first → last "iteration" | How the error shrinks |
|---|---|---|---|---|
| Interpolation, drug curve, 7 → 97 samples, held-out midpoints | linear | Newton DD, cubic | 0.931 → 0.00499 mg/L vs 0.405 → 2.52e-05 mg/L | about h² vs h⁴ |
| Integration, ∫ 5x e^(−2x) dx from 0.1 to 1.3, n = 2 → 256 | trapezoid | Simpson's 1/3 | 0.108 → 7.08e-06 vs 0.025 → 1.21e-10 | error ÷ 4 vs ÷ 16 when n doubles |
| Differentiation, e^(−0.2t), h = 1 → 1/128 | forward | central | 0.00878 → 7.73e-05 vs 0.000626 → 4.03e-08 (1/s) | error ÷ 2 vs ÷ 4 when h halves |
| Statistics, noisy C0·e^(−kt) (C0 = 8, k = 0.35) | log-linear | nonlinear (fminsearch) | RMS residual 0.189 vs 0.097 mg/L after 70 iterations | — |

Times per call: under 0.01 ms for every interpolation, integration and differentiation run except the cubic
Newton divided differences on 96 query points (0.18 ms); the log-linear fit 0.003 ms and the nonlinear fit
0.70 ms. Times differ between computers; what matters is how they grow with the number of iterations.
