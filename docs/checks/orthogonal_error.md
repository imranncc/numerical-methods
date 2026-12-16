# Check least squares residuals against every design column

The flat fit balances signed residuals exactly yet their projection onto the slope column has magnitude 26. Check every column before accepting the stationary point.

## Reproduce the comparison

From the repository root, run the [example](../../examples/orthogonal_error.m) in MATLAB.

```matlab
addpath('examples')
orthogonal_error()
```

An incorrect flat fit passes the mean check and fails slope orthogonality.

[Full output and changed line](results/orthogonal_error.txt) · [Verification procedure](../../runbooks/Verification.md) · [Compare weight_scale](./weight_scale.md) · [All checks](README.md)
