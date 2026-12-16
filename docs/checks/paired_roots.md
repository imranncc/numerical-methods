# Recover the small quadratic root from the product

The product of the roots should be one. A direct small root of zero violates that identity even though the large root appears accurate. Recover the reciprocal only after checking the large root is nonzero.

## Reproduce the comparison

From the repository root, run the [example](../../examples/paired_roots.m) in MATLAB.

```matlab
addpath('examples')
paired_roots()
```

The direct small root vanishes but the reconstructed pair has product one.

[Full output and changed line](results/paired_roots.txt) · [Verification procedure](../../runbooks/Verification.md) · [Compare small_gain](./small_gain.md) · [All checks](README.md)
