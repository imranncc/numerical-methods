# Separate accuracy from stability on a fast decay

The explicit factor is −2. Four applications amplify the magnitude sixteenfold. Implicit stepping stays bounded but leaves about 0.00391 against an exact value near 6.14e-6.

## Reproduce the comparison

From the repository root, run the [example](../../examples/decay_stability.m) in MATLAB.

```matlab
addpath('examples')
decay_stability()
```

The explicit magnitude grows past ten and the implicit value decays without matching the exact amplitude.

[Full output and changed line](results/decay_stability.txt) · [Verification procedure](../../runbooks/Verification.md) · [Compare stiff_modes](./stiff_modes.md) · [All checks](README.md)
