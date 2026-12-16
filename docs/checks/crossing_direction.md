# Estimate a period from crossings in the same direction

The signal crosses zero twice per cycle. Combining both directions gives about two seconds, while rising crossings give about four. Interpolation alone cannot correct a mistaken event definition.

## Reproduce the comparison

From the repository root, run the [example](../../examples/crossing_direction.m) in MATLAB.

```matlab
addpath('examples')
crossing_direction()
```

All crossings suggest two seconds while rising crossings recover four within 0.01 seconds.

[Full output and changed line](results/crossing_direction.txt) · [Verification procedure](../../runbooks/Verification.md) · [Compare phase_drift](./phase_drift.md) · [All checks](README.md)
