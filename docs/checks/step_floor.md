# Find where a smaller derivative step loses the signal

The middle step gives an error near 1.6e-11. At the smallest step both sample coordinates collapse to two, leaving a zero slope. Inspect the coordinates before interpreting a plateau as convergence.

## Reproduce the comparison

From the repository root, run the [example](../../examples/step_floor.m) in MATLAB.

```matlab
addpath('examples')
step_floor()
```

The middle central difference beats both endpoints and the smallest returns zero.

[Full output and changed line](results/step_floor.txt) · [Verification procedure](../../runbooks/Verification.md) · [Compare noise_floor](./noise_floor.md) · [All checks](README.md)
