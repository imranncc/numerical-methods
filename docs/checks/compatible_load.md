# Distinguish a redundant constraint from a conflicting load

The compatible load keeps the augmented rank at one. The alternative raises it to two, so no solution can satisfy both rows. Report inconsistency separately from nonuniqueness.

## Reproduce the comparison

From the repository root, run the [example](../../examples/compatible_load.m) in MATLAB.

```matlab
addpath('examples')
compatible_load()
```

The compatible load leaves rank one and the conflicting load raises it to two.

[Full output and changed line](results/compatible_load.txt) · [Verification procedure](../../runbooks/Verification.md) · [Compare rank_guard](./rank_guard.md) · [All checks](README.md)
