# Recover from a zero leading pivot in a banded solve

The first diagonal entry blocks a scalar sweep, yet the reciprocal condition estimate is about 0.057. A pivoted solve recovers the state. Dropping the off-diagonal couplings changes the problem.

## Reproduce the comparison

From the repository root, run the [example](../../examples/zero_band.m) in MATLAB.

```matlab
addpath('examples')
zero_band()
```

The leading diagonal vanishes yet the unique known profile is recovered.

[Full output and changed line](results/zero_band.txt) · [Verification procedure](../../runbooks/Verification.md) · [Compare tiny_pivot](./tiny_pivot.md) · [All checks](README.md)
