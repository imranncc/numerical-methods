# Track residuals through a finite difference root solve

The residual rises from about 4.28 to 6.13 on the first update, then falls to about 1.07e-14 by update six. A monotonicity requirement would reject this successful trace. Keep an explicit iteration limit.

## Reproduce the comparison

From the repository root, run the [example](../../examples/root_trace.m) in MATLAB.

```matlab
addpath('examples')
root_trace()
```

One update misses tolerance, the bounded loop reaches log(7) and the trace includes every update.

[Full output and changed line](results/root_trace.txt) · [Verification procedure](../../runbooks/Verification.md) · [Compare cycle_guard](./cycle_guard.md) · [All checks](README.md)
