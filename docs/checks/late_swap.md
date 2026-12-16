# Carry early multipliers through a later row exchange

The second exchange should also move the multipliers in column one. Undoing only that movement changes the factorization error from zero to 2.5. Inspect the completed columns when later pivots fail.

## Reproduce the comparison

From the repository root, run the [example](../../examples/late_swap.m) in MATLAB.

```matlab
addpath('examples')
late_swap()
```

The correct factor identity holds and undoing only the first multiplier swap breaks it.

[Full output and changed line](results/late_swap.txt) · [Verification procedure](../../runbooks/Verification.md) · [Compare pivot_rows](./pivot_rows.md) · [All checks](README.md)
