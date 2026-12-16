# Respect uneven sample times when integrating a ramp

The ramp averages six litres per second over three seconds. That independent check accounts for the 18-litre total. A unit clock assigns the short early intervals too much time and returns 14.5.

## Reproduce the comparison

From the repository root, run the [example](../../examples/sample_clock.m) in MATLAB.

```matlab
addpath('examples')
sample_clock()
```

Time weights recover 18 litres and constant spacing misses by more than one litre.

[Full output and changed line](results/sample_clock.txt) · [Verification procedure](../../runbooks/Verification.md) · [Compare volume_check](./volume_check.md) · [All checks](README.md)
