# Correct trapezoid bias with endpoint derivatives

The raw estimate exceeds the exact cubic integral by 0.125. The increasing endpoint slope predicts that sign. Reversing the correction doubles the bias.

## Reproduce the comparison

From the repository root, run the [example](../../examples/end_correction.m) in MATLAB.

```matlab
addpath('examples')
end_correction()
```

The correction integrates a cubic to 1e-12 while the uncorrected bias exceeds 0.01.

[Full output and changed line](results/end_correction.txt) · [Verification procedure](../../runbooks/Verification.md) · [Compare panel_weights](./panel_weights.md) · [All checks](README.md)
