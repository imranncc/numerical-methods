# Measure how far a changed knot affects the curve

Only the last observation changes. A prediction in the first interval stays fixed for the local interpolant. The global estimate moves by −0.3125, revealing dependence on the remote knot.

## Reproduce the comparison

From the repository root, run the [example](../../examples/local_change.m) in MATLAB.

```matlab
addpath('examples')
local_change()
```

A distant linear prediction stays fixed but the global polynomial moves.

[Full output and changed line](results/local_change.txt) · [Verification procedure](../../runbooks/Verification.md) · [Compare outside_support](./outside_support.md) · [All checks](README.md)
