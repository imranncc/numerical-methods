# Solve several loads with one triangular factor pair

The unchanged operator recovers both load columns exactly in this run. Adding the identity changes the operator and leaves an error near 0.77 with stale factors. Check the factor cache key as well as solve order.

## Reproduce the comparison

From the repository root, run the [example](../../examples/reuse_factors.m) in MATLAB.

```matlab
addpath('examples')
reuse_factors()
```

Both loads recover within 1e-12 and a stale factorization fails on the changed operator.

[Full output and changed line](results/reuse_factors.txt) · [Verification procedure](../../runbooks/Verification.md) · [Compare pivot_rows](./pivot_rows.md) · [All checks](README.md)
