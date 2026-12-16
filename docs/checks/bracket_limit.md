# Separate interval exhaustion from a verified root

Both intervals shrink to about 2.33e-10. The discontinuous function still has unit residual. Verify continuity assumptions before treating a sign change as existence of a zero.

## Reproduce the comparison

From the repository root, run the [example](../../examples/bracket_limit.m) in MATLAB.

```matlab
addpath('examples')
bracket_limit()
```

Both intervals shrink below 1e-9 but only the continuous fixture reaches the residual threshold.

[Full output and changed line](results/bracket_limit.txt) · [Verification procedure](../../runbooks/Verification.md) · [Compare root_domain](./root_domain.md) · [All checks](README.md)
