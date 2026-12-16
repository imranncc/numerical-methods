# Compare linear residuals across unit changes

Rescaling multiplies the raw residual by a million. The normalized values both stay near 4e-6 because the operator and load scale together. A fixed denominator would silently reintroduce unit dependence.

## Reproduce the comparison

From the repository root, run the [example](../../examples/scale_residual.m) in MATLAB.

```matlab
addpath('examples')
scale_residual()
```

Raw residuals differ by a million while normalized values agree within 1e-15.

[Full output and changed line](results/scale_residual.txt) · [Verification procedure](../../runbooks/Verification.md) · [Compare component_error](./component_error.md) · [All checks](README.md)
