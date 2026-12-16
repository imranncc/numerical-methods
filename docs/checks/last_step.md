# Land on a requested time with a shortened final step

Three advances consume 0.9 time units. The last increment must be about 0.1 to land on the target. Checking just the number of steps would accept an overshoot to 1.2.

## Reproduce the comparison

From the repository root, run the [example](../../examples/last_step.m) in MATLAB.

```matlab
addpath('examples')
last_step()
```

Four advances land at one and recover the exact constant rate integral.

[Full output and changed line](results/last_step.txt) · [Verification procedure](../../runbooks/Verification.md) · [Compare rejected_step](./rejected_step.md) · [All checks](README.md)
