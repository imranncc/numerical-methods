# Protect a small state from a dominant error scale

A global ratio of 0.001 looks safe. Comparing each channel to its own limit gives a worst ratio of ten. A shared maximum scale would allow the small component to exceed its budget.

## Reproduce the comparison

From the repository root, run the [example](../../examples/channel_limit.m) in MATLAB.

```matlab
addpath('examples')
channel_limit()
```

The aggregate test accepts a step that exceeds the small channel limit by a factor of ten.

[Full output and changed line](results/channel_limit.txt) · [Verification procedure](../../runbooks/Verification.md) · [Compare component_error](./component_error.md) · [All checks](README.md)
