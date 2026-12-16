# Compute a finite vector length when squaring overflows

The first output is an overflow flag. The true length is only five times the input scale, so the overflow occurs in the intermediate squares. Check intermediate range before increasing storage precision.

## Reproduce the comparison

From the repository root, run the [example](../../examples/safe_length.m) in MATLAB.

```matlab
addpath('examples')
safe_length()
```

The direct norm overflows while the scaled length agrees with the 3–4–5 ratio.

[Full output and changed line](results/safe_length.txt) · [Verification procedure](../../runbooks/Verification.md) · [Compare paired_roots](./paired_roots.md) · [All checks](README.md)
