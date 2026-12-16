# Verify fourth order decay error under mesh refinement

Error reduction factors of 16.86 and 16.42 approach the fourth-order expectation of sixteen. Moving one weight between middle stages preserves the total weight, so checking the sum alone misses the error.

## Reproduce the comparison

From the repository root, run the [example](../../examples/rk_order.m) in MATLAB.

```matlab
addpath('examples')
rk_order()
```

Doubling steps twice reduces endpoint errors by factors between 15 and 19.

[Full output and changed line](results/rk_order.txt) · [Verification procedure](../../runbooks/Verification.md) · [Compare step_estimate](./step_estimate.md) · [All checks](README.md)
