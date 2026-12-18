# Numerical checks

Start with a result that looks convincing. [Two grids agree on zero](hidden_pulse.md), [a tiny residual hides a large state error](weak_direction.md), and [a near-perfect fit misses four litres](volume_check.md).

Each note links to the working function, a related experiment and a text file with the full numerical row and one deliberately changed line. The recorded values come from a local MATLAB R2026b run on Apple silicon. Use the assertions for acceptance. Last digits may vary.

[How to reproduce a check](../../runbooks/Verification.md) · [Decision guide](../Decisions.md) · [Architecture](../Architecture.md)

## Floating point

- [D01 · Preserve tiny gains near one](small_gain.md) · [Output](results/small_gain.txt)
- [D02 · Measure small logarithmic changes without rounding away the input](log_increment.md) · [Output](results/log_increment.txt)
- [D03 · Find where a smaller derivative step loses the signal](step_floor.md) · [Output](results/step_floor.txt)
- [D04 · Cancel the leading bias in a symmetric slope](refine_slope.md) · [Output](results/refine_slope.txt)
- [D05 · Compare error growth in opposite recurrence directions](reverse_state.md) · [Output](results/reverse_state.txt)
- [D06 · Recover small charges lost in a running total](sum_order.md) · [Output](results/sum_order.txt)
- [D07 · Compute a finite vector length when squaring overflows](safe_length.md) · [Output](results/safe_length.txt)
- [D08 · Recover the small quadratic root from the product](paired_roots.md) · [Output](results/paired_roots.txt)
- [D09 · Measure the effect of reducing sensor precision](precision_budget.md) · [Output](results/precision_budget.txt)
- [D10 · Bound slope error from bounded sample noise](noise_floor.md) · [Output](results/noise_floor.txt)


## Integration

- [D11 · Respect uneven sample times when integrating a ramp](sample_clock.md) · [Output](results/sample_clock.txt)
- [D12 · Check alternating quadrature weights on a cubic](panel_weights.md) · [Output](results/panel_weights.txt)
- [D13 · Check a refinement estimate against an exact integral](estimate_area.md) · [Output](results/estimate_area.txt)
- [D14 · Split a sharp corner before spending more samples](corner_budget.md) · [Output](results/corner_budget.txt)
- [D15 · Expose false convergence on nested sample grids](hidden_pulse.md) · [Output](results/hidden_pulse.txt)
- [D16 · Correct trapezoid bias with endpoint derivatives](end_correction.md) · [Output](results/end_correction.txt)
- [D17 · Keep the last strip on an odd panel grid](odd_tail.md) · [Output](results/odd_tail.txt)
- [D18 · Eliminate two successive powers of quadrature error](romberg_table.md) · [Output](results/romberg_table.txt)
- [D19 · Count only new evaluations on a refined quadrature grid](reuse_nodes.md) · [Output](results/reuse_nodes.txt)
- [D20 · Remove an endpoint singularity before sampling](singular_edge.md) · [Output](results/singular_edge.txt)
- [D21 · Allocate a global error budget across subintervals](split_tolerance.md) · [Output](results/split_tolerance.txt)


## Linear systems

- [D22 · Apply row swaps to the right side of a linear solve](pivot_rows.md) · [Output](results/pivot_rows.txt)
- [D23 · Solve several loads with one triangular factor pair](reuse_factors.md) · [Output](results/reuse_factors.txt)
- [D24 · Check a sparse three-band operator against a known profile](band_solve.md) · [Output](results/band_solve.txt)
- [D25 · Compare linear residuals across unit changes](scale_residual.md) · [Output](results/scale_residual.txt)
- [D26 · Show how a small residual can hide a large state error](weak_direction.md) · [Output](results/weak_direction.txt)
- [D27 · Carry early multipliers through a later row exchange](late_swap.md) · [Output](results/late_swap.txt)
- [D28 · Compare growth with and without a pivot exchange](tiny_pivot.md) · [Output](results/tiny_pivot.txt)
- [D29 · Recover from a zero leading pivot in a banded solve](zero_band.md) · [Output](results/zero_band.txt)
- [D30 · Distinguish a redundant constraint from a conflicting load](compatible_load.md) · [Output](results/compatible_load.txt)
- [D31 · Check definiteness before trusting a Cholesky solve](factor_choice.md) · [Output](results/factor_choice.txt)
- [D32 · Expose a missed small equation behind a large load](component_error.md) · [Output](results/component_error.txt)


## Nonlinear solves

- [D33 · Stop a root update when its sampled slope vanishes](slope_guard.md) · [Output](results/slope_guard.txt)
- [D34 · Track residuals through a finite difference root solve](root_trace.md) · [Output](results/root_trace.txt)
- [D35 · Shorten an overshooting Newton step until the residual falls](damped_step.md) · [Output](results/damped_step.txt)
- [D36 · Check Jacobian orientation in a coupled correction](coupled_step.md) · [Output](results/coupled_step.txt)
- [D37 · Separate interval exhaustion from a verified root](bracket_limit.md) · [Output](results/bracket_limit.txt)
- [D38 · Detect a divergent frozen slope iteration](fixed_slope.md) · [Output](results/fixed_slope.txt)
- [D39 · Restore rapid convergence at a repeated root](multiplicity.md) · [Output](results/multiplicity.txt)
- [D40 · Detect a Newton cycle before exhausting the step budget](cycle_guard.md) · [Output](results/cycle_guard.txt)
- [D41 · Reject a tiny step with a large residual](scaled_stop.md) · [Output](results/scaled_stop.txt)
- [D42 · Reject an extraneous root introduced by squaring](root_domain.md) · [Output](results/root_domain.txt)


## Interpolation

- [D73 · Bound a sparse inverse lookup](amplitude_bounds.md) · [Output](results/amplitude_bounds.txt)
- [D43 · Detect negative spline predictions between positive readings](shape_check.md) · [Output](results/shape_check.txt)
- [D44 · Preserve sample pairs when sorting interpolation nodes](node_order.md) · [Output](results/node_order.txt)
- [D45 · Distinguish duplicate readings from contradictory knots](repeat_knot.md) · [Output](results/repeat_knot.txt)
- [D46 · Evaluate divided differences in their shifted basis](newton_basis.md) · [Output](results/newton_basis.txt)
- [D47 · Compare interpolation error near the ends of an interval](edge_nodes.md) · [Output](results/edge_nodes.txt)
- [D48 · Flag unsupported predictions beyond observed knots](outside_support.md) · [Output](results/outside_support.txt)
- [D49 · Measure how far a changed knot affects the curve](local_change.md) · [Output](results/local_change.txt)


## Time stepping

- [D50 · Advance the clock inside a midpoint evaluation](stage_clock.md) · [Output](results/stage_clock.txt)
- [D51 · Propagate the predicted state into a midpoint step](stage_state.md) · [Output](results/stage_state.txt)
- [D52 · Scale a step doubling estimate for the accepted trajectory](step_estimate.md) · [Output](results/step_estimate.txt)
- [D53 · Keep an absolute error floor through zero crossings](absolute_floor.md) · [Output](results/absolute_floor.txt)
- [D54 · Protect a small state from a dominant error scale](channel_limit.md) · [Output](results/channel_limit.txt)
- [D55 · Retry from the last accepted state after a failed step](rejected_step.md) · [Output](results/rejected_step.txt)
- [D56 · Land on a requested time with a shortened final step](last_step.md) · [Output](results/last_step.txt)
- [D57 · Verify fourth order decay error under mesh refinement](rk_order.md) · [Output](results/rk_order.txt)


## Dynamics

- [D58 · Separate accuracy from stability on a fast decay](decay_stability.md) · [Output](results/decay_stability.txt)
- [D59 · Keep a fast component from corrupting a slow decay](stiff_modes.md) · [Output](results/stiff_modes.txt)
- [D60 · Measure energy drift across many oscillator steps](orbit_energy.md) · [Output](results/orbit_energy.txt)
- [D61 · Check oscillator phase even when energy is conserved](phase_drift.md) · [Output](results/phase_drift.txt)
- [D62 · Estimate a period from crossings in the same direction](crossing_direction.md) · [Output](results/crossing_direction.txt)
- [D63 · Separate initial state sensitivity from solver error](perturbation_growth.md) · [Output](results/perturbation_growth.txt)


## Curve fitting

- [D64 · Center calibration times before estimating a slope](center_clock.md) · [Output](results/center_clock.txt)
- [D65 · Reject a calibration with indistinguishable slopes](rank_guard.md) · [Output](results/rank_guard.txt)
- [D66 · Compare logarithmic and additive fitting losses](loss_scale.md) · [Output](results/loss_scale.txt)
- [D67 · Whiten observations by their standard deviations](weight_scale.md) · [Output](results/weight_scale.txt)
- [D68 · Check least squares residuals against every design column](orthogonal_error.md) · [Output](results/orthogonal_error.txt)
- [D69 · Detect information lost when forming normal equations](gram_rank.md) · [Output](results/gram_rank.txt)
- [D70 · Compare absolute and squared loss under an isolated spike](outlier_loss.md) · [Output](results/outlier_loss.txt)
- [D71 · Keep a repeated setting out of a validation split](holdout_leak.md) · [Output](results/holdout_leak.txt)
- [D72 · Validate fitted flow on withheld samples and total volume](volume_check.md) · [Output](results/volume_check.txt)
