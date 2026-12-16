# Keep a fast component from corrupting a slow decay

The slow component reaches about 0.349, close to its exponential reference. The fast component grows from 1e-5 to about 10.49 with explicit updates. Monitor both modes even when the fast state starts tiny.

## Reproduce the comparison

From the repository root, run the [example](../../examples/stiff_modes.m) in MATLAB.

```matlab
addpath('examples')
stiff_modes()
```

The slow state stays near its reference while explicit fast stepping amplifies tiny initial data above one.

[Full output and changed line](results/stiff_modes.txt) · [Verification procedure](../../runbooks/Verification.md) · [Compare decay_stability](./decay_stability.md) · [All checks](README.md)
