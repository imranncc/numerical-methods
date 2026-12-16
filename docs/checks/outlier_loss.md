# Compare absolute and squared loss under an isolated spike

The spike moves the mean to 17 while the median stays at five. The median saves 34 units of absolute error and the mean saves 720 units of squared error. Decide which consequence matters before ranking fits.

## Reproduce the comparison

From the repository root, run the [example](../../examples/outlier_loss.m) in MATLAB.

```matlab
addpath('examples')
outlier_loss()
```

The median reduces absolute error while the mean reduces squared error.

[Full output and changed line](results/outlier_loss.txt) · [Verification procedure](../../runbooks/Verification.md) · [Compare loss_scale](./loss_scale.md) · [All checks](README.md)
