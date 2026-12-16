# Allocate a global error budget across subintervals

Each half misses by 1/6, below the individual allowance of 0.2. Both errors have the same sign and sum to 1/3. Halving the spacing reduces the combined error to 1/12.

## Reproduce the comparison

From the repository root, run the [example](../../examples/split_tolerance.m) in MATLAB.

```matlab
addpath('examples')
split_tolerance()
```

Each local error passes alone but their sum exceeds the limit until both pieces are refined.

[Full output and changed line](results/split_tolerance.txt) · [Verification procedure](../../runbooks/Verification.md) · [Compare channel_limit](./channel_limit.md) · [All checks](README.md)
