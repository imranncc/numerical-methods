# Remove an endpoint singularity before sampling

The substitution contributes a factor of twice the new coordinate. Cancel before evaluating at zero to avoid a zero times infinity intermediate. The remaining constant two spans an interval of length two.

## Reproduce the comparison

From the repository root, run the [example](../../examples/singular_edge.m) in MATLAB.

```matlab
addpath('examples')
singular_edge()
```

The original grid includes infinity while the transformed grid recovers area four.

[Full output and changed line](results/singular_edge.txt) · [Verification procedure](../../runbooks/Verification.md) · [Compare end_correction](./end_correction.md) · [All checks](README.md)
