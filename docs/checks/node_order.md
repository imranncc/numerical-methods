# Preserve sample pairs when sorting interpolation nodes

Sorting the times moves the original second reading to the first position. Reorder the responses with the same permutation. The correct midpoint is four, while detached pairs produce seven.

## Reproduce the comparison

From the repository root, run the [example](../../examples/node_order.m) in MATLAB.

```matlab
addpath('examples')
node_order()
```

Reordered pairs recover the ramp midpoint and detached readings give a different value.

[Full output and changed line](results/node_order.txt) · [Verification procedure](../../runbooks/Verification.md) · [Compare newton_basis](./newton_basis.md) · [All checks](README.md)
