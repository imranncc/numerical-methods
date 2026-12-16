# Detect a divergent frozen slope iteration

For the linear residual the error multiplier is one minus six divided by the cached slope. The two choices give magnitudes 0.5 and 2. Reusing a single cached value erases that distinction.

## Reproduce the comparison

From the repository root, run the [example](../../examples/fixed_slope.m) in MATLAB.

```matlab
addpath('examples')
fixed_slope()
```

One slope halves the error and the other doubles it.

[Full output and changed line](results/fixed_slope.txt) · [Verification procedure](../../runbooks/Verification.md) · [Compare multiplicity](./multiplicity.md) · [All checks](README.md)
