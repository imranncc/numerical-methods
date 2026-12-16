# Check definiteness before trusting a Cholesky solve

The second Cholesky status is two, identifying the pivot where the factorization stops. A reciprocal condition estimate of 0.5 rules out a singular operator in this example. Select a solver that permits negative directions.

## Reproduce the comparison

From the repository root, run the [example](../../examples/factor_choice.m) in MATLAB.

```matlab
addpath('examples')
factor_choice()
```

Only the positive operator accepts Cholesky while the other remains invertible.

[Full output and changed line](results/factor_choice.txt) · [Verification procedure](../../runbooks/Verification.md) · [Compare compatible_load](./compatible_load.md) · [All checks](README.md)
