# Advance the clock inside a midpoint evaluation

The midpoint clock advances by a quarter of a time unit. The slope increases by half a unit, so the half-step integral gains 0.25 over a frozen clock. A time-independent fixture would miss this bug.

## Reproduce the comparison

From the repository root, run the [example](../../examples/stage_clock.m) in MATLAB.

```matlab
addpath('examples')
stage_clock()
```

The midpoint integrates a linear ramp exactly and the frozen clock misses by 0.25.

[Full output and changed line](results/stage_clock.txt) · [Verification procedure](../../runbooks/Verification.md) · [Compare stage_state](./stage_state.md) · [All checks](README.md)
