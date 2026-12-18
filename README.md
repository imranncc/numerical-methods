# When the numbers agree

Two sampling grids give the same answer. Can both miss the entire signal? These 73 small MATLAB experiments pair a tempting conclusion with an independent check.

## Try a missed pulse

Start base MATLAB in this directory. No downloads, toolboxes or input files are required.

```matlab
addpath('examples')
hidden_pulse()
```

Expect `[0 0 0.0078125]`. A triangular pulse peaks at 43/128. Both regular grids sample only zeros. Adding the peak and its two edges recovers the triangle's area of 1/128. This works because the edges are known. Agreement alone gives no bound for an unknown signal.

## Follow a flow measurement

Run `volume_check()` after the same setup. A fictional meter reads litres per second at five integer seconds. Its readings alternate around a ramp. Compare a line with a quartic at four withheld half seconds, then integrate both estimates over four seconds. Read the three pairs as training error, withheld error and litres, with the line first. The reference volume is 40 litres. Choosing by training error alone favors the wrong model.

| Question | Start with |
| --- | --- |
| When does a short step erase motion? | [Derivative sweep](examples/step_floor.m) |
| What if the sample clock is irregular? | [Ramp volume](examples/sample_clock.m) |
| Can an inaccurate solution satisfy the equations? | [Weak direction](examples/weak_direction.m) |
| Does a narrow interval prove a root? | [Sign jump](examples/bracket_limit.m) |
| Can a smooth fit predict negative flow? | [Shape check](examples/shape_check.m) |

## What can three samples tell us?

Run `amplitude_bounds()` with the examples folder on the path. Two curves agree at all three fictional coordinates but reach 3 MPa at different counts. [Inspect both crossings](docs/checks/amplitude_bounds.md) and the assumption behind each.

## Follow a simulated oscillator

Compare `orbit_energy()` with `phase_drift()`. The first tracks the largest energy deviation over 600 steps. The second shows how a method that preserves amplitude can still lose a radian of phase. For a sampled signal, `crossing_direction()` shows why alternating rising and falling crossings halve the reported period.

## Verify the collection

Run `matlab -batch "review_cases"` from this directory or call `review_cases` in MATLAB. Expect 73 PASS lines in the complete set. Each function owns its input, computes both outcomes and asserts the comparison before returning a row vector. The runner discovers local examples, rejects shadowed functions and restores the search path. It checks the file list against expected.txt before execution and stops on the first failure. Keep that file with the complete set. See [architecture](docs/Architecture.md) for the eight groups. See the [decision and output guide](docs/Decisions.md) and [diagnosis steps](runbooks/Diagnosis.md).

The examples use double precision, synthetic inputs and fixed thresholds. They demonstrate failure modes on specific data. They do not certify a general solver, a sensor or a worst-case error bound. Last digits may vary across platforms.
