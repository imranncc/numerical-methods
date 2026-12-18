# Can three points identify a crossing?

The fictional table below uses fatigue amplitude as an interpolation example. Assume the curve is continuous and strictly decreasing between samples.

| Cycles | Amplitude (MPa) |
| ---: | ---: |
| 100 | 8 |
| 1,000 | 4 |
| 10,000 | 2 |

At 3 MPa the crossing lies strictly between 1,000 and 10,000 cycles. Connecting the last two samples with a straight line puts it halfway at 5,500. Insert one extra knot at (2,000, 3) and join consecutive points with straight lines. Repeat with (8,000, 3) instead. Both curves preserve the three samples and decrease on every segment.

The row `[1000 10000 2000 8000]` reports the two enclosing counts followed by the two example crossings. The last pair illustrates the ambiguity. Any interior count could serve as the extra knot. These are fictional coordinates only.

## Reproduce the comparison

```matlab
addpath('examples')
amplitude_bounds()
```

The [function](../../examples/amplitude_bounds.m) checks each curve at the original samples and one cycle on each side of its crossing. A query of 4 MPa gives the pair [1000 1000]. Queries of 1 and 9 MPa must raise the range error. Replacing the bracket with two copies of 5,500 loses the distinction between a chosen rule and a sample constraint.

[Output and changed line](results/amplitude_bounds.txt) · [Verification procedure](../../runbooks/Verification.md) · [Compare a sign jump](bracket_limit.md) · [All checks](README.md)
