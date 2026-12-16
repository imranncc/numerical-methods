# Expose false convergence on nested sample grids

The peak lies between regular nodes. Width 2/128 and height one give area 1/128. Agreement of the two zero estimates only describes the sampled locations. Test a shifted grid when the peak position is unknown.

## Reproduce the comparison

From the repository root, run the [example](../../examples/hidden_pulse.m) in MATLAB.

```matlab
addpath('examples')
hidden_pulse()
```

Both grids return zero yet peak-aware nodes recover area 1/128.

[Full output and changed line](results/hidden_pulse.txt) · [Verification procedure](../../runbooks/Verification.md) · [Compare corner_budget](./corner_budget.md) · [All checks](README.md)
