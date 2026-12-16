# Show how a small residual can hide a large state error

A perturbation in opposite directions nearly cancels between columns. The residual falls below 1.5e-11 despite a unit error in the state. Check sensitivity before translating a residual threshold into accuracy.

## Reproduce the comparison

From the repository root, run the [example](../../examples/weak_direction.m) in MATLAB.

```matlab
addpath('examples')
weak_direction()
```

Residual below 1e-9 coexists with a unit solution error.

[Full output and changed line](results/weak_direction.txt) · [Verification procedure](../../runbooks/Verification.md) · [Compare gram_rank](./gram_rank.md) · [All checks](README.md)
