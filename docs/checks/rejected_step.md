# Retry from the last accepted state after a failed step

The rejected trial would set the state to zero. Keeping that value poisons both retries even if the final clock is correct. Check state, time and accepted count together.

## Reproduce the comparison

From the repository root, run the [example](../../examples/rejected_step.m) in MATLAB.

```matlab
addpath('examples')
rejected_step()
```

A rejected unit step leaves two accepted half steps and final state one quarter.

[Full output and changed line](results/rejected_step.txt) · [Verification procedure](../../runbooks/Verification.md) · [Compare last_step](./last_step.md) · [All checks](README.md)
