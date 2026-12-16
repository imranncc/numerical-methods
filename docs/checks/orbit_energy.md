# Measure energy drift across many oscillator steps

After 600 steps the explicit energy multiplier exceeds 391. Sequential updates keep the largest relative excursion near 5.26 percent. Inspect the full trajectory because the final error alone can hide oscillating drift.

## Reproduce the comparison

From the repository root, run the [example](../../examples/orbit_energy.m) in MATLAB.

```matlab
addpath('examples')
orbit_energy()
```

After 600 steps explicit energy grows over a hundredfold while sequential energy stays within six percent throughout.

[Full output and changed line](results/orbit_energy.txt) · [Verification procedure](../../runbooks/Verification.md) · [Compare phase_drift](./phase_drift.md) · [All checks](README.md)
