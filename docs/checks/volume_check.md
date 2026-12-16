# Validate fitted flow on withheld samples and total volume

The quartic matches the five readings almost exactly yet underestimates the volume by about 3.95 litres. The line recovers 40 litres and predicts the withheld rates. Compare both rate and volume because signed errors can cancel.

## Reproduce the comparison

From the repository root, run the [example](../../examples/volume_check.m) in MATLAB.

```matlab
addpath('examples')
volume_check()
```

A line beats a quartic on withheld rates and recovers 40 litres within 1e-10 while the quartic misses by over one litre.

[Full output and changed line](results/volume_check.txt) · [Verification procedure](../../runbooks/Verification.md) · [Compare holdout_leak](./holdout_leak.md) · [All checks](README.md)
