# Check alternating quadrature weights on a cubic

The cubic part contributes four and the constant contributes twenty. The alternating weights recover both. A trapezoid bias near 0.111 is visible even though both methods see exactly the same samples.

## Reproduce the comparison

From the repository root, run the [example](../../examples/panel_weights.m) in MATLAB.

```matlab
addpath('examples')
panel_weights()
```

The weighted sum gives 24 within 1e-12 and trapezoids overshoot.

[Full output and changed line](results/panel_weights.txt) · [Verification procedure](../../runbooks/Verification.md) · [Compare odd_tail](./odd_tail.md) · [All checks](README.md)
