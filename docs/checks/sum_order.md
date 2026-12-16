# Recover small charges lost in a running total

The spacing at the starting balance is four units. Each separate unit falls below half a spacing. Grouping all 32 makes the update representable. A streaming implementation would need to retain the discarded increments.

## Reproduce the comparison

From the repository root, run the [example](../../examples/sum_order.m) in MATLAB.

```matlab
addpath('examples')
sum_order()
```

The grouped total preserves all 32 units while the running balance loses them.

[Full output and changed line](results/sum_order.txt) · [Verification procedure](../../runbooks/Verification.md) · [Compare precision_budget](./precision_budget.md) · [All checks](README.md)
