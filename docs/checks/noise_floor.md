# Bound slope error from bounded sample noise

Opposite endpoint errors add in the numerator, then division by twice the spacing gives noise divided by spacing. Moving from 0.2 to 0.02 multiplies the error by ten. Equal-sign errors would cancel and hide the effect.

## Reproduce the comparison

From the repository root, run the [example](../../examples/noise_floor.m) in MATLAB.

```matlab
addpath('examples')
noise_floor()
```

A tenfold reduction in spacing amplifies opposite endpoint errors tenfold.

[Full output and changed line](results/noise_floor.txt) · [Verification procedure](../../runbooks/Verification.md) · [Compare step_floor](./step_floor.md) · [All checks](README.md)
