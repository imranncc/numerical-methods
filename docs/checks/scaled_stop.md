# Reject a tiny step with a large residual

A step of 9e-12 changes the exponent by nine. The new residual exceeds eight thousand. Inspect the size of the step in the natural scale of the function before accepting it.

## Reproduce the comparison

From the repository root, run the [example](../../examples/scaled_stop.m) in MATLAB.

```matlab
addpath('examples')
scaled_stop()
```

A correction below 1e-9 leaves a residual above one.

[Full output and changed line](results/scaled_stop.txt) · [Verification procedure](../../runbooks/Verification.md) · [Compare bracket_limit](./bracket_limit.md) · [All checks](README.md)
