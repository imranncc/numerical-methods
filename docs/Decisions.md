# Choosing a check

Each proposed choice applies to its fixed fixture. Rows follow the expression order below. Units are dimensionless unless specified. Run from the root after adding the examples folder.

## Floating point

### D01 · Preserve tiny gains near one

Direct subtraction loses a small response. Rationalization adds a division and assumes a positive radicand. Recheck for complex inputs.

Run [`small_gain`](../examples/small_gain.m). Direct zero versus a positive gain within one spacing of u/2.

Output order follows `[direct stable]`.

### D02 · Measure small logarithmic changes without rounding away the input

Adding one hides signed drift. Use log1p while the original increment is available. Reconsider for already aggregated ratios.

Run [`log_increment`](../examples/log_increment.m). Both plain logs vanish while the signed pair survives to one spacing.

Output order follows `[plain retained]`.

### D03 · Find where a smaller derivative step loses the signal

A very short step can sample the same point twice. Compare three scales against an analytic derivative. Repeat the sweep when the input scale changes.

Run [`step_floor`](../examples/step_floor.m). The middle central difference beats both endpoints and the smallest returns zero.

Output order follows `[err]`.

### D04 · Cancel the leading bias in a symmetric slope

A second stencil costs two samples. Extrapolate only in the smooth regime. Drop it if noise dominates.

Run [`refine_slope`](../examples/refine_slope.m). Fourth order correction reduces fine error by over 100 times.

Output order follows `[abs(d-1) abs(corrected-1)]`.

### D05 · Compare error growth in opposite recurrence directions

An unstable forward update multiplies seed error. Backward evaluation needs a terminal estimate. Reopen if only the initial condition is known.

Run [`reverse_state`](../examples/reverse_state.m). Starting one spacing high yields a forward error above 0.01 and a backward error below 1e-12.

Output order follows `[forward-1 backward-1]`.

### D06 · Recover small charges lost in a running total

Accumulating tiny charges after a large balance discards each increment. Group like scales before adding. Streaming data may need compensated accumulation instead.

Run [`sum_order`](../examples/sum_order.m). The grouped total preserves all 32 units while the running balance loses them.

Output order follows `[running-balance grouped-balance]`.

### D07 · Compute a finite vector length when squaring overflows

Direct squares exceed the representable range. Scaling in hypot costs an extra normalization. Revisit for arbitrary dimension.

Run [`safe_length`](../examples/safe_length.m). The direct norm overflows while the scaled length agrees with the 3–4–5 ratio.

Output order follows `[isinf(naive) ratio]`.

### D08 · Recover the small quadratic root from the product

The small positive branch subtracts nearly equal numbers. Use the product after finding the large root. A zero product needs its own branch.

Run [`paired_roots`](../examples/paired_roots.m). The direct small root vanishes but the reconstructed pair has product one.

Output order follows `[direct small large*small]`.

### D09 · Measure the effect of reducing sensor precision

A small offset survives in double but disappears in single. Subtract the baseline before storage if available. A changing baseline needs separate metadata.

Run [`precision_budget`](../examples/precision_budget.m). Single storage loses the raw offset and retains the centered one exactly.

Output order follows `[raw centered]`.

### D10 · Bound slope error from bounded sample noise

Shorter stencils amplify measurement error even in exact arithmetic. Compare a worst-case perturbation with its analytic envelope. Random errors need a different model.

Run [`noise_floor`](../examples/noise_floor.m). A tenfold reduction in spacing amplifies opposite endpoint errors tenfold.

Output order follows `[err noise./h]`.

## Integration

### D11 · Respect uneven sample times when integrating a ramp

A unit grid biases accumulated volume. Require measured timestamps and audit their order if samples come from a device.

Run [`sample_clock`](../examples/sample_clock.m). Time weights recover 18 litres and constant spacing misses by more than one litre.

Output order follows `[uniform timed]`.

### D12 · Check alternating quadrature weights on a cubic

Equal interior weights bias curved profiles. Composite Simpson needs an even panel count and uniform spacing. Use measured trapezoids for irregular data.

Run [`panel_weights`](../examples/panel_weights.m). The weighted sum gives 24 within 1e-12 and trapezoids overshoot.

Output order follows `[area trapz(x,y)]`.

### D13 · Check a refinement estimate against an exact integral

Using the entire grid difference exaggerates fine error. Scale by the expected second order factor and verify the regime before reuse on rough signals.

Run [`estimate_area`](../examples/estimate_area.m). The ratio sits near four and the scaled estimate tracks true error within one percent.

Output order follows `[gap actual]`.

### D14 · Split a sharp corner before spending more samples

Uniform refinement misses an off-grid kink. A known breakpoint saves samples but requires location metadata. Reopen for an unknown onset.

Run [`corner_budget`](../examples/corner_budget.m). Three targeted nodes beat 17 uniform nodes by more than 1e-5 absolute area.

Output order follows `[coarse split truth]`.

### D15 · Expose false convergence on nested sample grids

Two grids can miss the same narrow pulse. Add a shifted probe or known boundary nodes. Revisit the sampling budget if no width bound exists.

Run [`hidden_pulse`](../examples/hidden_pulse.m). Both grids return zero yet peak-aware nodes recover area 1/128.

Output order follows `[trapz(a,pulse(a)) trapz(b,pulse(b)) trapz(c,pulse(c))]`.

### D16 · Correct trapezoid bias with endpoint derivatives

Known boundary slopes remove cubic bias without more interior evaluations. Noisy boundary derivatives may cost more than another panel.

Run [`end_correction`](../examples/end_correction.m). The correction integrates a cubic to 1e-12 while the uncorrected bias exceeds 0.01.

Output order follows `[raw corrected]`.

### D17 · Keep the last strip on an odd panel grid

For an odd panel count, combine a two-panel rule and a three-panel rule. Splitting the stencil complicates indexing. Prefer a uniform even mesh when sampling is free.

Run [`odd_tail`](../examples/odd_tail.m). The mixed rule integrates a cubic to 1e-12 while a trapezoid tail adds visible bias.

Output order follows `[mixed fallback]`.

### D18 · Eliminate two successive powers of quadrature error

A second extrapolation column cancels quartic bias at the cost of nested refinements. Stop when smooth even-power behavior fails.

Run [`romberg_table`](../examples/romberg_table.m). A quartic retains error after one column and reaches 6.4 after two.

Output order follows `[t s r]`.

### D19 · Count only new evaluations on a refined quadrature grid

Reusing a parent estimate halves sampling work for deterministic functions. Cache invalidation matters for time-varying signals.

Run [`reuse_nodes`](../examples/reuse_nodes.m). Four old panels need only four new midpoint calls to match a fresh nine-node sum.

Output order follows `[numel(mid) numel(full) estimate trapz(full,f(full))]`.

### D20 · Remove an endpoint singularity before sampling

A direct endpoint evaluation diverges. Substitute x = u squared and extend the simplified integrand at zero. Other singularities need their own mapping.

Run [`singular_edge`](../examples/singular_edge.m). The original grid includes infinity while the transformed grid recovers area four.

Output order follows `[any(isinf(direct)) area]`.

### D21 · Allocate a global error budget across subintervals

Accepting the full tolerance on both halves can overspend the total. Divide it conservatively and refine failed pieces. Reallocate if work is strongly asymmetric.

Run [`split_tolerance`](../examples/split_tolerance.m). Each local error passes alone but their sum exceeds the limit until both pieces are refined.

Output order follows `[local sum(local) adjusted]`.

## Linear systems

### D22 · Apply row swaps to the right side of a linear solve

Reordering coefficients alone changes the system. Retain the permutation at extra storage cost. Prefer index vectors for large matrices.

Run [`pivot_rows`](../examples/pivot_rows.m). The permuted solve recovers the known state and skipping the swap leaves a residual above one.

Output order follows `[norm(good-x,inf) norm(A*bad-b,inf)]`.

### D23 · Solve several loads with one triangular factor pair

Reusing a factor pair saves repeated elimination only for a fixed operator. Keep loads as columns. Refactor when any coefficient changes.

Run [`reuse_factors`](../examples/reuse_factors.m). Both loads recover within 1e-12 and a stale factorization fails on the changed operator.

Output order follows `[norm(solve(B)-X,inf) norm(solve(changed*X)-X,inf)]`.

### D24 · Check a sparse three-band operator against a known profile

A symmetric fixture hides swapped bands. Store unequal bands sparsely and pay for indexed assembly. Recheck boundary rows for periodic endpoints.

Run [`band_solve`](../examples/band_solve.m). At most 3n-2 entries, error below 1e-11 and the transpose gives a visibly different profile.

Output order follows `[nnz(A) norm(A\b-x,inf) norm(A'\b-x,inf)]`.

### D25 · Compare linear residuals across unit changes

Absolute thresholds depend on units. Normalize by the data and solution scales. Define a zero denominator policy before generalizing beyond nonzero loads.

Run [`scale_residual`](../examples/scale_residual.m). Raw residuals differ by a million while normalized values agree within 1e-15.

Output order follows `[raw rel]`.

### D26 · Show how a small residual can hide a large state error

Residuals measure equation mismatch. Compare with a known state when conditioning is poor. Real data needs an uncertainty model instead.

Run [`weak_direction`](../examples/weak_direction.m). Residual below 1e-9 coexists with a unit solution error.

Output order follows `[norm(A*trial-A*x,inf) norm(trial-x,inf) rcond(A)]`.

### D27 · Carry early multipliers through a later row exchange

A second pivot moves earlier multipliers as well as the active block. Preserve the full permutation. Recheck when using packed factors.

Run [`late_swap`](../examples/late_swap.m). The correct factor identity holds and undoing only the first multiplier swap breaks it.

Output order follows `[norm(P*A-L*U,inf) norm(P*A-stale*U,inf) P(2,3)]`.

### D28 · Compare growth with and without a pivot exchange

Nonzero pivots can create huge multipliers. Compare growth before accepting unpivoted elimination. Structured positive systems may allow cheaper factors.

Run [`tiny_pivot`](../examples/tiny_pivot.m). Unpivoted growth exceeds a trillion while the pivoted factor stays bounded by two.

Output order follows `[max(abs(raw)) max(abs(U(:)))]`.

### D29 · Recover from a zero leading pivot in a banded solve

A stopped Thomas sweep need not imply a singular operator. Pay for pivoting when the first diagonal vanishes. Reject genuinely singular systems separately.

Run [`zero_band`](../examples/zero_band.m). The leading diagonal vanishes yet the unique known profile is recovered.

Output order follows `[stalled rcond(A) norm(x-[2;-1;3],inf)]`.

### D30 · Distinguish a redundant constraint from a conflicting load

Rank loss alone cannot distinguish many solutions from none. Compare augmented ranks. Near-dependent noisy rows require a tolerance review.

Run [`compatible_load`](../examples/compatible_load.m). The compatible load leaves rank one and the conflicting load raises it to two.

Output order follows `[rank(A) rank([A b]) rank([A c])]`.

### D31 · Check definiteness before trusting a Cholesky solve

Symmetry alone permits negative energy directions. Inspect the factorization status before using a triangular solve. Pivoted methods still handle indefinite matrices.

Run [`factor_choice`](../examples/factor_choice.m). Only the positive operator accepts Cholesky while the other remains invertible.

Output order follows `[p q norm(R'*R-A) rcond(B)]`.

### D32 · Expose a missed small equation behind a large load

Normwise error can hide a completely wrong channel. Check each nonzero equation scale. Zero rows require a separate absolute threshold.

Run [`component_error`](../examples/component_error.m). The normwise ratio falls below 1e-9 while one channel loses its entire signal.

Output order follows `[norm(r,inf)/norm(b,inf) max(r./abs(b))]`.

## Nonlinear solves

### D33 · Stop a root update when its sampled slope vanishes

A forward step can straddle a turning point. Stop before division and retry at a smaller scale. Require a bracket if slope recovery fails.

Run [`slope_guard`](../examples/slope_guard.m). The first slope vanishes and the shorter probe gives a finite update with a lower residual.

Output order follows `[d trial]`.

### D34 · Track residuals through a finite difference root solve

An iteration count alone hides failure. Store a bounded residual trace with the initial state. Switch to a rolling window for long runs.

Run [`root_trace`](../examples/root_trace.m). One update misses tolerance, the bounded loop reaches log(7) and the trace includes every update.

Output order follows `[x k r]`.

### D35 · Shorten an overshooting Newton step until the residual falls

A full step can increase error near a flat tangent. Halve the trial at most eight times. Use a bracket when no trial improves.

Run [`damped_step`](../examples/damped_step.m). The full step worsens the residual and the first accepted step reduces it.

Output order follows `[abs(f(x)) errors(1) scales(j) errors(j)]`.

### D36 · Check Jacobian orientation in a coupled correction

Transposition goes unnoticed on symmetric systems. Use a nonsymmetric derivative and a directional check. Revisit finite differences for noisy evaluations.

Run [`coupled_step`](../examples/coupled_step.m). The directional mismatch stays below 1e-5 and only the correct solve reduces the residual.

Output order follows `[norm((F(x+h*v)-F(x))/h-J*v) norm(F(x-J\F(x))) norm(F(x-J'\F(x))) norm(F(x))]`.

### D37 · Separate interval exhaustion from a verified root

A sign jump can fool bisection. Retain both interval width and residual. Scale tolerances before using physical units.

Run [`bracket_limit`](../examples/bracket_limit.m). Both intervals shrink below 1e-9 but only the continuous fixture reaches the residual threshold.

Output order follows `[width residual]`.

### D38 · Detect a divergent frozen slope iteration

A cached derivative saves evaluations but can amplify error near a root. Check the local contraction factor before reuse. Refresh the slope outside that neighborhood.

Run [`fixed_slope`](../examples/fixed_slope.m). One slope halves the error and the other doubles it.

Output order follows `[gain]`.

### D39 · Restore rapid convergence at a repeated root

A repeated zero slows the standard tangent update. Scale the correction only when multiplicity is known. Incorrect scaling can overshoot a simple zero.

Run [`multiplicity`](../examples/multiplicity.m). Ordinary Newton halves the distance while a double-root correction reaches the target immediately.

Output order follows `[abs(plain-2) abs(modified-2)]`.

### D40 · Detect a Newton cycle before exhausting the step budget

Alternating iterates can satisfy a return-to-start check. Require a small residual before accepting a repeat. Noisy cycles need a proximity rule.

Run [`cycle_guard`](../examples/cycle_guard.m). The third state repeats the first with a nonzero residual.

Output order follows `[x repeated accepted]`.

### D41 · Reject a tiny step with a large residual

An absolute step threshold ignores steep scaling. Evaluate the residual before declaring success. Scale the two tests independently when units change.

Run [`scaled_stop`](../examples/scaled_stop.m). A correction below 1e-9 leaves a residual above one.

Output order follows `[step residual accept]`.

### D42 · Reject an extraneous root introduced by squaring

Transforming an equation can add candidates. Pay for a final substitution in the original domain. Preserve branch conditions for complex variables.

Run [`root_domain`](../examples/root_domain.m). Two algebraic candidates satisfy the squared relation and only the positive branch survives.

Output order follows `[transformed original valid]`.

## Interpolation

### D73 · Bound a sparse inverse lookup

At 3 MPa the fictional table brackets the crossing between 1,000 and 10,000 cycles. A straight segment picks 5,500. Two other strictly decreasing curves through all the samples pick 2,000 and 8,000. Report the enclosing counts unless an interpolation rule is justified. At a sampled amplitude both limits coincide. Outside the range the lookup stops.

Run [`amplitude_bounds`](../examples/amplitude_bounds.m). The row gives lower and upper sample counts followed by two possible crossing counts, all in cycles. [Inspect the comparison](checks/amplitude_bounds.md).

### D43 · Detect negative spline predictions between positive readings

Smooth splines may overshoot. Use shape preserving interpolation to keep a floor at the cost of second derivative continuity. Reconsider for oscillatory processes.

Run [`shape_check`](../examples/shape_check.m). Both reproduce knots but the spline dips below zero while the shape preserving curve stays positive.

Output order follows `[min(smooth) min(bounded)]`.

### D44 · Preserve sample pairs when sorting interpolation nodes

Sorting abscissas alone silently changes the measured curve. Retain the index permutation. Resolve duplicate knots separately.

Run [`node_order`](../examples/node_order.m). Reordered pairs recover the ramp midpoint and detached readings give a different value.

Output order follows `[good bad]`.

### D45 · Distinguish duplicate readings from contradictory knots

A divided difference cannot use repeated abscissas without derivative data. Merge identical observations only. Handle real scatter as a fitting problem.

Run [`repeat_knot`](../examples/repeat_knot.m). Two identical readings collapse and two unequal ones raise a conflict flag.

Output order follows `[double(conflict')]`.

### D46 · Evaluate divided differences in their shifted basis

Newton coefficients depend on the preceding nodes. Nested evaluation avoids expanding them into powers. Recompute the basis if the node order changes.

Run [`newton_basis`](../examples/newton_basis.m). The shifted evaluation gives 23 at four while the power interpretation fails.

Output order follows `[nested power]`.

### D47 · Compare interpolation error near the ends of an interval

Equal spacing can amplify edge errors. Cluster nodes where acquisition is flexible. Check another mesh before extrapolating to measured grids.

Run [`edge_nodes`](../examples/edge_nodes.m). Cosine nodes reduce peak error by at least a factor of two on the dense grid.

Output order follows `[err]`.

### D48 · Flag unsupported predictions beyond observed knots

Unmarked extrapolation can turn positive samples into negative estimates. Return a validity mask and report only in-domain predictions. Extrapolation needs a physical model.

Run [`outside_support`](../examples/outside_support.m). The boundary is accepted and the next timestamp is rejected despite a finite extension.

Output order follows `[valid extended]`.

### D49 · Measure how far a changed knot affects the curve

A global polynomial spreads a local revision. Linear interpolation preserves remote segments at the expense of derivative continuity. Reconsider if slopes must be continuous.

Run [`local_change`](../examples/local_change.m). A distant linear prediction stays fixed but the global polynomial moves.

Output order follows `[diff(local) diff(globalFit)]`.

## Time stepping

### D50 · Advance the clock inside a midpoint evaluation

A frozen time argument passes autonomous tests. Include explicit time dependence when verifying internal stages. Use a higher order reference for nonlinear forcing.

Run [`stage_clock`](../examples/stage_clock.m). The midpoint integrates a linear ramp exactly and the frozen clock misses by 0.25.

Output order follows `[mid frozen]`.

### D51 · Propagate the predicted state into a midpoint step

A midpoint clock alone cannot update a state-dependent slope. Pay for the predictor and compare against the exponential solution. Stability still limits the step.

Run [`stage_state`](../examples/stage_state.m). At a quarter step midpoint error is below 0.004 while Euler error exceeds 0.02.

Output order follows `[abs(mid-exp(-h)) abs(euler-exp(-h))]`.

### D52 · Scale a step doubling estimate for the accepted trajectory

The raw discrepancy mixes two local errors. Divide by the order-dependent factor for the refined result. Verify asymptotic behavior before adapting.

Run [`step_estimate`](../examples/step_estimate.m). The scaled estimate predicts fine error within five percent and the full difference overstates it.

Output order follows `[delta estimate actual]`.

### D53 · Keep an absolute error floor through zero crossings

Relative tolerances vanish at zero. A per-component floor makes the decision finite. Choose floors from meaningful resolution in physical data.

Run [`absolute_floor`](../examples/absolute_floor.m). A near-zero channel passes the mixed threshold and fails a purely relative test.

Output order follows `[err./scale all(err <= rel)]`.

### D54 · Protect a small state from a dominant error scale

One global norm masks small variables. Normalize each channel before taking a maximum. Separate units demand individual absolute tolerances.

Run [`channel_limit`](../examples/channel_limit.m). The aggregate test accepts a step that exceeds the small channel limit by a factor of ten.

Output order follows `[aggregate worst]`.

### D55 · Retry from the last accepted state after a failed step

Committing a failed trial moves the initial condition. Preserve the prior state through rejection. General controllers must cap retries.

Run [`rejected_step`](../examples/rejected_step.m). A rejected unit step leaves two accepted half steps and final state one quarter.

Output order follows `[t y accepted]`.

### D56 · Land on a requested time with a shortened final step

Repeated fixed steps can cross the reporting time. Shorten the remainder and preserve the requested horizon. Dense output is preferable for many queries.

Run [`last_step`](../examples/last_step.m). Four advances land at one and recover the exact constant rate integral.

Output order follows `[t y h]`.

### D57 · Verify fourth order decay error under mesh refinement

A single endpoint can hide an incorrect stage weight. Measure global convergence before roundoff dominates. Recheck for discontinuous right sides.

Run [`rk_order`](../examples/rk_order.m). Doubling steps twice reduces endpoint errors by factors between 15 and 19.

Output order follows `[err ratio]`.

## Dynamics

### D58 · Separate accuracy from stability on a fast decay

A large explicit step grows a dissipative mode. Backward Euler damps it but still incurs amplitude error. Reduce spacing for waveform fidelity.

Run [`decay_stability`](../examples/decay_stability.m). The explicit magnitude grows past ten and the implicit value decays without matching the exact amplitude.

Output order follows `[explicit implicit exact]`.

### D59 · Keep a fast component from corrupting a slow decay

Step selection based on the slow mode alone misses an unstable fast component. Treat the fast equation implicitly. Reassess splitting when modes couple.

Run [`stiff_modes`](../examples/stiff_modes.m). The slow state stays near its reference while explicit fast stepping amplifies tiny initial data above one.

Output order follows `[slow fast damped]`.

### D60 · Measure energy drift across many oscillator steps

Simultaneous Euler updates add energy. Sequential velocity and position updates bound drift in this oscillator. Monitor phase separately over long runs.

Run [`orbit_energy`](../examples/orbit_energy.m). After 600 steps explicit energy grows over a hundredfold while sequential energy stays within six percent throughout.

Output order follows `[growth max(abs(energy-1))]`.

### D61 · Check oscillator phase even when energy is conserved

Unit modulus alone cannot certify timing. Track unwrapped phase as well as energy. Event times are an alternative when phase is unavailable.

Run [`phase_drift`](../examples/phase_drift.m). The midpoint factor has unit modulus but accumulates over one radian of lag.

Output order follows `[abs(factor)^n lag]`.

### D62 · Estimate a period from crossings in the same direction

Mixing rising and falling roots halves a period. Filter by direction and interpolate between samples. A tangency requires different event logic.

Run [`crossing_direction`](../examples/crossing_direction.m). All crossings suggest two seconds while rising crossings recover four within 0.01 seconds.

Output order follows `[mean(diff(times)) mean(diff(rise))]`.

### D63 · Separate initial state sensitivity from solver error

Nearby trajectories can diverge even with an exact update. Propagate a known perturbation alongside the state. Nonlinear saturation limits the linear prediction.

Run [`perturbation_growth`](../examples/perturbation_growth.m). The same perturbation grows 1024 times under an exact doubling map while normalized growth stays constant.

Output order follows `[gap(end)/u max(abs(normalized-u))]`.

## Curve fitting

### D64 · Center calibration times before estimating a slope

Raw timestamps inflate the design condition number. Keep the origin with the coefficients. Revisit scaling if time spans several orders of magnitude.

Run [`center_clock`](../examples/center_clock.m). Centering cuts conditioning by over a million and recovers the slope to 1e-10.

Output order follows `[cond(A) cond(B) fit']`.

### D65 · Reject a calibration with indistinguishable slopes

Repeated inputs allow many exact fits. Check numerical rank before interpreting coefficients. Introduce a noise threshold for near duplicates.

Run [`rank_guard`](../examples/rank_guard.m). Two slopes agree on training data but disagree by two units at a new setting.

Output order follows `[rank(A) norm(diff(training,1,2)) abs(diff(future))]`.

### D66 · Compare logarithmic and additive fitting losses

Logging positive responses changes the loss. Score each constant fit in both spaces. Reject log loss when zero readings matter.

Run [`loss_scale`](../examples/loss_scale.m). Each optimum wins in its own units and loses in the other.

Output order follows `[level linear logged]`.

### D67 · Whiten observations by their standard deviations

An unreliable reading can dominate an unweighted estimate. Divide equations by standard deviation once. Unknown or correlated errors need a different weighting model.

Run [`weight_scale`](../examples/weight_scale.m). Whitening agrees with the inverse variance mean and pulls the estimate below 11.

Output order follows `[mean(y) level reference]`.

### D68 · Check least squares residuals against every design column

A zero mean residual verifies only the intercept. Check all design directions. Weighted fits require the corresponding inner product.

Run [`orthogonal_error`](../examples/orthogonal_error.m). An incorrect flat fit passes the mean check and fails slope orthogonality.

Output order follows `[abs(sum(flat)) norm(A'*flat) norm(A'*r)]`.

### D69 · Detect information lost when forming normal equations

The Gram matrix squares conditioning and can lose independent directions. Use a rectangular solve despite the extra factorization cost. Reassess with a noise model for weak directions.

Run [`gram_rank`](../examples/gram_rank.m). The design retains two directions, its Gram matrix retains one and direct recovery stays within 1e-6.

Output order follows `[rank(A) rank(A'*A) norm(A\b-x,inf)]`.

### D70 · Compare absolute and squared loss under an isolated spike

Squared loss pulls a constant model toward an isolated spike. A median resists a minority of outliers but discards magnitude information. Revisit if spikes are real events.

Run [`outlier_loss`](../examples/outlier_loss.m). The median reduces absolute error while the mean reduces squared error.

Output order follows `[models l1 l2]`.

### D71 · Keep a repeated setting out of a validation split

Splitting repeated settings by row leaks identical predictors. Hold out a whole setting to test interpolation. Group by device instead for transfer across devices.

Run [`holdout_leak`](../examples/holdout_leak.m). A duplicate-based split reports zero error while a held-out setting misses by one.

Output order follows `[norm(seen-y(2:2:6)) abs(unseen-1)]`.

### D72 · Validate fitted flow on withheld samples and total volume

Exact interpolation follows sensor noise. Withhold clean checkpoints and compare litres as well as rates. Change the linear model when residuals show curvature.

Run [`volume_check`](../examples/volume_check.m). A line beats a quartic on withheld rates and recovers 40 litres within 1e-10 while the quartic misses by over one litre.

Output order follows `[training unseen litres]`.
