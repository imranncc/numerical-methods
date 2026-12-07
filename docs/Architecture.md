# Experiment design

`review_cases` → local folder and name check → fixed numerical experiment → assertion → finite row → console

Every example is a zero-input MATLAB function. The first statement after its help text starts the fixture. Inputs are double precision except where a conversion is the experiment. A row records quantities in the order given by the [decision guide](Decisions.md). A failed numerical claim raises the case name followed by `:check`. A missing example in the complete set raises `review:inventory`. The runner restores the caller's search path through cleanup. It needs permission to read files only.

## Choose a question

| Area | Comparison | Read first |
| --- | --- | --- |
| Floating point | Smaller steps versus representable signals | [Noise envelope](../examples/noise_floor.m) |
| Integration | Sampling budget versus error budget | [Subinterval limits](../examples/split_tolerance.m) |
| Linear systems | Stable elimination versus correct assembly | [Second pivot](../examples/late_swap.m) |
| Nonlinear solves | A repeated state versus a solved equation | [Two-cycle](../examples/cycle_guard.m) |
| Interpolation | Agreement at knots versus shape between them | [Positive readings](../examples/shape_check.m) |
| Time stepping | Trial states versus accepted states | [Rejected step](../examples/rejected_step.m) |
| Dynamics | Amplitude versus timing | [Phase drift](../examples/phase_drift.m) |
| Curve fitting | Training agreement versus prediction | [Withheld flow](../examples/volume_check.m) |

## Boundaries

The runner visits files alphabetically. The examples share no persistent state. Running one function directly bypasses inventory checks. A subset without expected.txt uses discovery, so always confirm the complete set has 72 names. A name list does not authenticate source bytes. Inspect source before execution.

Exact dyadic quantities use equality. Numerical approximations use tolerances, factor comparisons or ordering. Some examples deliberately compute a nonfinite intermediate and return an indicator. A nonfinite returned measurement is always an error. The fixtures have no random seeds, network calls, external data, timing benchmarks or write operations. A fixed experiment cannot guarantee behavior for arbitrary inputs.
