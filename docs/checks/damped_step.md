# Shorten an overshooting Newton step until the residual falls

The full step raises the residual from 7.875 to 1323. The first improving scale is one eighth. Check that the search takes the first acceptable trial in descending order.

## Reproduce the comparison

From the repository root, run the [example](../../examples/damped_step.m) in MATLAB.

```matlab
addpath('examples')
damped_step()
```

The full step worsens the residual and the first accepted step reduces it.

[Full output and changed line](results/damped_step.txt) · [Verification procedure](../../runbooks/Verification.md) · [Compare root_trace](./root_trace.md) · [All checks](README.md)
