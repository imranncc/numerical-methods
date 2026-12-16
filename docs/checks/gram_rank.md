# Detect information lost when forming normal equations

Forming the Gram matrix reduces numerical rank from two to one here. The rectangular solve still recovers the state within about 5.1e-8. Near this threshold inspect precision and data scale on each platform.

## Reproduce the comparison

From the repository root, run the [example](../../examples/gram_rank.m) in MATLAB.

```matlab
addpath('examples')
gram_rank()
```

The design retains two directions, its Gram matrix retains one and direct recovery stays within 1e-6.

[Full output and changed line](results/gram_rank.txt) · [Verification procedure](../../runbooks/Verification.md) · [Compare center_clock](./center_clock.md) · [All checks](README.md)
