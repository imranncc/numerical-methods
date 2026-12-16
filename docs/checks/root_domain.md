# Reject an extraneous root introduced by squaring

Squaring admits both −2 and 3. The square root in the original equation cannot equal a negative value. Substitution exposes the extra candidate with a residual of four.

## Reproduce the comparison

From the repository root, run the [example](../../examples/root_domain.m) in MATLAB.

```matlab
addpath('examples')
root_domain()
```

Two algebraic candidates satisfy the squared relation and only the positive branch survives.

[Full output and changed line](results/root_domain.txt) · [Verification procedure](../../runbooks/Verification.md) · [Compare bracket_limit](./bracket_limit.md) · [All checks](README.md)
