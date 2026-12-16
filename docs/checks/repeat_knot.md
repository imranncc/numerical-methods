# Distinguish duplicate readings from contradictory knots

A repeated abscissa is harmless if both readings agree. Restrict the conflict check to repeated positions so normal changes between distinct samples do not trigger it.

## Reproduce the comparison

From the repository root, run the [example](../../examples/repeat_knot.m) in MATLAB.

```matlab
addpath('examples')
repeat_knot()
```

Two identical readings collapse and two unequal ones raise a conflict flag.

[Full output and changed line](results/repeat_knot.txt) · [Verification procedure](../../runbooks/Verification.md) · [Compare rank_guard](./rank_guard.md) · [All checks](README.md)
