# Evaluate divided differences in their shifted basis

The second Newton term uses the distance from the second node. At four the nested evaluation gives 23, which agrees with the generating polynomial. Treating the coefficients as powers gives 41.

## Reproduce the comparison

From the repository root, run the [example](../../examples/newton_basis.m) in MATLAB.

```matlab
addpath('examples')
newton_basis()
```

The shifted evaluation gives 23 at four while the power interpretation fails.

[Full output and changed line](results/newton_basis.txt) · [Verification procedure](../../runbooks/Verification.md) · [Compare node_order](./node_order.md) · [All checks](README.md)
