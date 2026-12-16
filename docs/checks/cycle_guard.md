# Detect a Newton cycle before exhausting the step budget

The sequence goes from zero to one and back to zero. The initial residual is two, so revisiting the first point provides no evidence of a root. Compare against earlier iterates separately from the convergence test.

## Reproduce the comparison

From the repository root, run the [example](../../examples/cycle_guard.m) in MATLAB.

```matlab
addpath('examples')
cycle_guard()
```

The third state repeats the first with a nonzero residual.

[Full output and changed line](results/cycle_guard.txt) · [Verification procedure](../../runbooks/Verification.md) · [Compare root_trace](./root_trace.md) · [All checks](README.md)
