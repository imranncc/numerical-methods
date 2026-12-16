# Check oscillator phase even when energy is conserved

The amplitude stays at one while a small angular error accumulates to about 2.009 radians over 200 steps. Checking only one step understates the timing error by a factor of 200.

## Reproduce the comparison

From the repository root, run the [example](../../examples/phase_drift.m) in MATLAB.

```matlab
addpath('examples')
phase_drift()
```

The midpoint factor has unit modulus but accumulates over one radian of lag.

[Full output and changed line](results/phase_drift.txt) · [Verification procedure](../../runbooks/Verification.md) · [Compare orbit_energy](./orbit_energy.md) · [All checks](README.md)
