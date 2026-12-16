# Compare logarithmic and additive fitting losses

The arithmetic mean wins on squared errors in the original units. The geometric mean wins after logging. Compare the two candidates within each loss because the losses use different scales.

## Reproduce the comparison

From the repository root, run the [example](../../examples/loss_scale.m) in MATLAB.

```matlab
addpath('examples')
loss_scale()
```

Each optimum wins in its own units and loses in the other.

[Full output and changed line](results/loss_scale.txt) · [Verification procedure](../../runbooks/Verification.md) · [Compare outlier_loss](./outlier_loss.md) · [All checks](README.md)
