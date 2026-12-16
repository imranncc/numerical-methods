# Eliminate two successive powers of quadrature error

After the first elimination the two estimates are still above 6.4. Their remaining errors scale by sixteen. Reusing the factor four in the second column removes the wrong term.

## Reproduce the comparison

From the repository root, run the [example](../../examples/romberg_table.m) in MATLAB.

```matlab
addpath('examples')
romberg_table()
```

A quartic retains error after one column and reaches 6.4 after two.

[Full output and changed line](results/romberg_table.txt) · [Verification procedure](../../runbooks/Verification.md) · [Compare refine_slope](./refine_slope.md) · [All checks](README.md)
