# Compare error growth in opposite recurrence directions

Sixteen multiplications by eight amplify one spacing at unity to 1/16. In the reverse direction a much larger starting discrepancy shrinks to about 1.78e-15. Compare amplification per update before comparing starting accuracy.

## Reproduce the comparison

From the repository root, run the [example](../../examples/reverse_state.m) in MATLAB.

```matlab
addpath('examples')
reverse_state()
```

Starting one spacing high yields a forward error above 0.01 and a backward error below 1e-12.

[Full output and changed line](results/reverse_state.txt) · [Verification procedure](../../runbooks/Verification.md) · [Compare perturbation_growth](./perturbation_growth.md) · [All checks](README.md)
