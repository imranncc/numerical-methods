# Reject a calibration with indistinguishable slopes

The two fitted lines coincide at the only measured setting but differ by two at the next one. Counting columns would suggest two independent directions despite rank one.

## Reproduce the comparison

From the repository root, run the [example](../../examples/rank_guard.m) in MATLAB.

```matlab
addpath('examples')
rank_guard()
```

Two slopes agree on training data but disagree by two units at a new setting.

[Full output and changed line](results/rank_guard.txt) · [Verification procedure](../../runbooks/Verification.md) · [Compare compatible_load](./compatible_load.md) · [All checks](README.md)
