# Check a refinement estimate against an exact integral

The two successive gaps differ by a factor near four. The fine-grid error should therefore be about one third of the smaller gap. Applying that scaling twice produces a falsely reassuring estimate.

## Reproduce the comparison

From the repository root, run the [example](../../examples/estimate_area.m) in MATLAB.

```matlab
addpath('examples')
estimate_area()
```

The ratio sits near four and the scaled estimate tracks true error within one percent.

[Full output and changed line](results/estimate_area.txt) · [Verification procedure](../../runbooks/Verification.md) · [Compare step_estimate](./step_estimate.md) · [All checks](README.md)
