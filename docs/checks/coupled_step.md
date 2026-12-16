# Check Jacobian orientation in a coupled correction

The directional test differs by about 4.1e-6. Applying the derivative with the correct orientation reduces the residual from 0.486 to 0.0152. Transposing it raises the residual to 1.97.

## Reproduce the comparison

From the repository root, run the [example](../../examples/coupled_step.m) in MATLAB.

```matlab
addpath('examples')
coupled_step()
```

The directional mismatch stays below 1e-5 and only the correct solve reduces the residual.

[Full output and changed line](results/coupled_step.txt) · [Verification procedure](../../runbooks/Verification.md) · [Compare late_swap](./late_swap.md) · [All checks](README.md)
