# Compare interpolation error near the ends of an interval

With the same polynomial degree, clustering the nodes reduces the observed maximum error from 1.177 to 0.0748. This is a maximum on 801 probes. A finer grid could reveal a larger peak.

## Reproduce the comparison

From the repository root, run the [example](../../examples/edge_nodes.m) in MATLAB.

```matlab
addpath('examples')
edge_nodes()
```

Cosine nodes reduce peak error by at least a factor of two on the dense grid.

[Full output and changed line](results/edge_nodes.txt) · [Verification procedure](../../runbooks/Verification.md) · [Compare shape_check](./shape_check.md) · [All checks](README.md)
