# Center calibration times before estimating a slope

Moving the time origin lowers the design condition number from about 5e11 to two. The fitted intercept of 9.75 now belongs at the mean time. Keep the origin when interpreting that coefficient.

## Reproduce the comparison

From the repository root, run the [example](../../examples/center_clock.m) in MATLAB.

```matlab
addpath('examples')
center_clock()
```

Centering cuts conditioning by over a million and recovers the slope to 1e-10.

[Full output and changed line](results/center_clock.txt) · [Verification procedure](../../runbooks/Verification.md) · [Compare gram_rank](./gram_rank.md) · [All checks](README.md)
