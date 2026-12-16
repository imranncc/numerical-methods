# Keep an absolute error floor through zero crossings

At zero the relative allowance vanishes. The absolute floor gives a finite ratio of 0.1 there and leaves the large component at 0.5. A finite ratio is essential before choosing the next step.

## Reproduce the comparison

From the repository root, run the [example](../../examples/absolute_floor.m) in MATLAB.

```matlab
addpath('examples')
absolute_floor()
```

A near-zero channel passes the mixed threshold and fails a purely relative test.

[Full output and changed line](results/absolute_floor.txt) · [Verification procedure](../../runbooks/Verification.md) · [Compare channel_limit](./channel_limit.md) · [All checks](README.md)
