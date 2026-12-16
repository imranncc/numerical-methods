# Stop a root update when its sampled slope vanishes

The wide probe sees equal function values on opposite sides of a turning point. The shorter probe yields slope −0.875 and a finite trial near −0.397. Check the sampled points before treating a zero slope as a stationary point.

## Reproduce the comparison

From the repository root, run the [example](../../examples/slope_guard.m) in MATLAB.

```matlab
addpath('examples')
slope_guard()
```

The first slope vanishes and the shorter probe gives a finite update with a lower residual.

[Full output and changed line](results/slope_guard.txt) · [Verification procedure](../../runbooks/Verification.md) · [Compare damped_step](./damped_step.md) · [All checks](README.md)
