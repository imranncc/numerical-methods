# Compare growth with and without a pivot exchange

The pivot is nonzero but its reciprocal is about 2.8e14. The unpivoted update creates entries of that scale from unit data. Pivoting keeps the largest upper entry at one.

## Reproduce the comparison

From the repository root, run the [example](../../examples/tiny_pivot.m) in MATLAB.

```matlab
addpath('examples')
tiny_pivot()
```

Unpivoted growth exceeds a trillion while the pivoted factor stays bounded by two.

[Full output and changed line](results/tiny_pivot.txt) · [Verification procedure](../../runbooks/Verification.md) · [Compare zero_band](./zero_band.md) · [All checks](README.md)
