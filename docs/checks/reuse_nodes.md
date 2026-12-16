# Count only new evaluations on a refined quadrature grid

Four fresh midpoint values complete a nine-node mesh because five endpoints were already sampled. The example counts node values, not elapsed time or vectorized function invocations.

## Reproduce the comparison

From the repository root, run the [example](../../examples/reuse_nodes.m) in MATLAB.

```matlab
addpath('examples')
reuse_nodes()
```

Four old panels need only four new midpoint calls to match a fresh nine-node sum.

[Full output and changed line](results/reuse_nodes.txt) · [Verification procedure](../../runbooks/Verification.md) · [Compare estimate_area](./estimate_area.md) · [All checks](README.md)
