# Measure the effect of reducing sensor precision

The offset is one eighth of a single-precision spacing at this baseline. Subtracting after conversion cannot recover it. Store the baseline separately if downstream users need absolute values.

## Reproduce the comparison

From the repository root, run the [example](../../examples/precision_budget.m) in MATLAB.

```matlab
addpath('examples')
precision_budget()
```

Single storage loses the raw offset and retains the centered one exactly.

[Full output and changed line](results/precision_budget.txt) · [Verification procedure](../../runbooks/Verification.md) · [Compare sum_order](./sum_order.md) · [All checks](README.md)
