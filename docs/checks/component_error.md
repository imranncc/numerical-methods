# Expose a missed small equation behind a large load

The largest load is a trillion times the small one. Dividing after taking maxima hides a complete loss in the second row. Form the relative errors before reducing them to a single value.

## Reproduce the comparison

From the repository root, run the [example](../../examples/component_error.m) in MATLAB.

```matlab
addpath('examples')
component_error()
```

The normwise ratio falls below 1e-9 while one channel loses its entire signal.

[Full output and changed line](results/component_error.txt) · [Verification procedure](../../runbooks/Verification.md) · [Compare scale_residual](./scale_residual.md) · [All checks](README.md)
