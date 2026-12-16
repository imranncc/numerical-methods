# Measure small logarithmic changes without rounding away the input

Both plain logarithms report zero. The opposite signs in the retained pair rule out a small constant bias as an explanation. Check that the increment reaches log1p before adding the baseline.

## Reproduce the comparison

From the repository root, run the [example](../../examples/log_increment.m) in MATLAB.

```matlab
addpath('examples')
log_increment()
```

Both plain logs vanish while the signed pair survives to one spacing.

[Full output and changed line](results/log_increment.txt) · [Verification procedure](../../runbooks/Verification.md) · [Compare small_gain](./small_gain.md) · [All checks](README.md)
