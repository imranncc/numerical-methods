# Preserve tiny gains near one

At one, adding 2⁻⁵⁶ rounds straight back to one. The denominator of the rationalized expression can tolerate that rounding because the numerator still holds the increment. Preserve the original input until after division.

## Reproduce the comparison

From the repository root, run the [example](../../examples/small_gain.m) in MATLAB.

```matlab
addpath('examples')
small_gain()
```

Direct zero versus a positive gain within one spacing of u/2.

[Full output and changed line](results/small_gain.txt) · [Verification procedure](../../runbooks/Verification.md) · [Compare log_increment](./log_increment.md) · [All checks](README.md)
