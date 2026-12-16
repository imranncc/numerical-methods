# Cancel the leading bias in a symmetric slope

The second raw error is about a quarter of the first. That ratio motivates the factor four. The corrected error falls to about 8.15e-6. If the ratio changes substantially, estimate the leading power again.

## Reproduce the comparison

From the repository root, run the [example](../../examples/refine_slope.m) in MATLAB.

```matlab
addpath('examples')
refine_slope()
```

Fourth order correction reduces fine error by over 100 times.

[Full output and changed line](results/refine_slope.txt) · [Verification procedure](../../runbooks/Verification.md) · [Compare romberg_table](./romberg_table.md) · [All checks](README.md)
