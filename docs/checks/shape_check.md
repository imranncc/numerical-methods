# Detect negative spline predictions between positive readings

Both curves agree at the knots. Between the middle readings the spline reaches −0.5125 while the shape-preserving curve keeps the 0.1 floor. Check extrema between measurements when a negative reading has no meaning.

## Reproduce the comparison

From the repository root, run the [example](../../examples/shape_check.m) in MATLAB.

```matlab
addpath('examples')
shape_check()
```

Both reproduce knots but the spline dips below zero while the shape preserving curve stays positive.

[Full output and changed line](results/shape_check.txt) · [Verification procedure](../../runbooks/Verification.md) · [Compare edge_nodes](./edge_nodes.md) · [All checks](README.md)
