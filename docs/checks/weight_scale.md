# Whiten observations by their standard deviations

The noisy reading has ten times the standard deviation and therefore one hundredth the weight. Dividing both sides by standard deviation gives about 10.149. Dividing twice exaggerates the downweighting.

## Reproduce the comparison

From the repository root, run the [example](../../examples/weight_scale.m) in MATLAB.

```matlab
addpath('examples')
weight_scale()
```

Whitening agrees with the inverse variance mean and pulls the estimate below 11.

[Full output and changed line](results/weight_scale.txt) · [Verification procedure](../../runbooks/Verification.md) · [Compare orthogonal_error](./orthogonal_error.md) · [All checks](README.md)
