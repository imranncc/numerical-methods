# Restore rapid convergence at a repeated root

The derivative of a squared distance is twice the distance. The ordinary update therefore removes half the distance per step. Doubling the correction works here because the multiplicity is known.

## Reproduce the comparison

From the repository root, run the [example](../../examples/multiplicity.m) in MATLAB.

```matlab
addpath('examples')
multiplicity()
```

Ordinary Newton halves the distance while a double-root correction reaches the target immediately.

[Full output and changed line](results/multiplicity.txt) · [Verification procedure](../../runbooks/Verification.md) · [Compare fixed_slope](./fixed_slope.md) · [All checks](README.md)
