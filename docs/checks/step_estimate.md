# Scale a step doubling estimate for the accepted trajectory

The coarse and fine estimates differ by 8.04e-6. Dividing by three predicts 2.68e-6 for the refined result, close to the independently measured 2.73e-6. Keep track of which trajectory is accepted.

## Reproduce the comparison

From the repository root, run the [example](../../examples/step_estimate.m) in MATLAB.

```matlab
addpath('examples')
step_estimate()
```

The scaled estimate predicts fine error within five percent and the full difference overstates it.

[Full output and changed line](results/step_estimate.txt) · [Verification procedure](../../runbooks/Verification.md) · [Compare estimate_area](./estimate_area.md) · [All checks](README.md)
