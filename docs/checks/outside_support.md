# Flag unsupported predictions beyond observed knots

The last measured point remains valid at two. Extending one more unit gives a finite value of −1 outside the sample domain. Derive the validity mask from the observations.

## Reproduce the comparison

From the repository root, run the [example](../../examples/outside_support.m) in MATLAB.

```matlab
addpath('examples')
outside_support()
```

The boundary is accepted and the next timestamp is rejected despite a finite extension.

[Full output and changed line](results/outside_support.txt) · [Verification procedure](../../runbooks/Verification.md) · [Compare local_change](./local_change.md) · [All checks](README.md)
