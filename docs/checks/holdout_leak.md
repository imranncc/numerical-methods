# Keep a repeated setting out of a validation split

A row split repeats all inputs across the boundary and reports zero error. Holding out the middle setting exposes a one-unit interpolation error. Split by the unit that will actually be unseen.

## Reproduce the comparison

From the repository root, run the [example](../../examples/holdout_leak.m) in MATLAB.

```matlab
addpath('examples')
holdout_leak()
```

A duplicate-based split reports zero error while a held-out setting misses by one.

[Full output and changed line](results/holdout_leak.txt) · [Verification procedure](../../runbooks/Verification.md) · [Compare volume_check](./volume_check.md) · [All checks](README.md)
