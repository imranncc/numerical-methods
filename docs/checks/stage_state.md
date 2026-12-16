# Propagate the predicted state into a midpoint step

The predicted midpoint state is 0.875. Reusing the starting value collapses the method to Euler and raises the error from about 0.00245 to 0.0288. The clock alone cannot reveal this mistake.

## Reproduce the comparison

From the repository root, run the [example](../../examples/stage_state.m) in MATLAB.

```matlab
addpath('examples')
stage_state()
```

At a quarter step midpoint error is below 0.004 while Euler error exceeds 0.02.

[Full output and changed line](results/stage_state.txt) · [Verification procedure](../../runbooks/Verification.md) · [Compare stage_clock](./stage_clock.md) · [All checks](README.md)
