# Apply row swaps to the right side of a linear solve

The permutation belongs on the load before forward substitution. Omitting it gives residual twelve. Check the equation in the original row order to avoid validating a consistently permuted mistake.

## Reproduce the comparison

From the repository root, run the [example](../../examples/pivot_rows.m) in MATLAB.

```matlab
addpath('examples')
pivot_rows()
```

The permuted solve recovers the known state and skipping the swap leaves a residual above one.

[Full output and changed line](results/pivot_rows.txt) · [Verification procedure](../../runbooks/Verification.md) · [Compare late_swap](./late_swap.md) · [All checks](README.md)
