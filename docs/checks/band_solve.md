# Check a sparse three-band operator against a known profile

A 48-row three-band matrix contains 48 diagonal entries and two bands of 47. That count survives transposition. The asymmetric profile distinguishes the orientation with an error near ten.

## Reproduce the comparison

From the repository root, run the [example](../../examples/band_solve.m) in MATLAB.

```matlab
addpath('examples')
band_solve()
```

At most 3n-2 entries, error below 1e-11 and the transpose gives a visibly different profile.

[Full output and changed line](results/band_solve.txt) · [Verification procedure](../../runbooks/Verification.md) · [Compare zero_band](./zero_band.md) · [All checks](README.md)
