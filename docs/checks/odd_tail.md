# Keep the last strip on an odd panel grid

The mixed stencil shares one boundary sample between its two pieces. Shifting the final four nodes left counts the wrong interval. Check that the shared node sits at the end of the first pair of panels.

## Reproduce the comparison

From the repository root, run the [example](../../examples/odd_tail.m) in MATLAB.

```matlab
addpath('examples')
odd_tail()
```

The mixed rule integrates a cubic to 1e-12 while a trapezoid tail adds visible bias.

[Full output and changed line](results/odd_tail.txt) · [Verification procedure](../../runbooks/Verification.md) · [Compare panel_weights](./panel_weights.md) · [All checks](README.md)
