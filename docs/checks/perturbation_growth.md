# Separate initial state sensitivity from solver error

Each exact doubling expands the absolute gap. Dividing by the known amplification recovers the seed difference at every step. This isolates sensitivity from any integration error.

## Reproduce the comparison

From the repository root, run the [example](../../examples/perturbation_growth.m) in MATLAB.

```matlab
addpath('examples')
perturbation_growth()
```

The same perturbation grows 1024 times under an exact doubling map while normalized growth stays constant.

[Full output and changed line](results/perturbation_growth.txt) · [Verification procedure](../../runbooks/Verification.md) · [Compare reverse_state](./reverse_state.md) · [All checks](README.md)
