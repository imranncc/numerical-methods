# Split a sharp corner before spending more samples

The two triangular pieces have areas given by half the squared widths. Splitting at 0.31 recovers their sum, 0.2861. The regular grid bridges the minimum and adds about 0.00015.

## Reproduce the comparison

From the repository root, run the [example](../../examples/corner_budget.m) in MATLAB.

```matlab
addpath('examples')
corner_budget()
```

Three targeted nodes beat 17 uniform nodes by more than 1e-5 absolute area.

[Full output and changed line](results/corner_budget.txt) · [Verification procedure](../../runbooks/Verification.md) · [Compare hidden_pulse](./hidden_pulse.md) · [All checks](README.md)
