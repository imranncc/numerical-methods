# Verify a numerical comparison

[Browse the checks](../docs/checks/README.md) · [Diagnose a failure](Diagnosis.md) · [Runner source](../review_cases.m)

## Run the complete set

Use a clean working copy with base MATLAB available. Confirm that [expected.txt](../expected.txt) exists and contains 72 distinct names before starting. The runner falls back to file discovery if this list is absent. In that mode a missing example paired with an unexpected one can still produce 72 distinct names.

From the repository root run `matlab -batch "review_cases"`. Require a successful exit and one PASS row for each expected name. Compare the names as well as the count. The runner stops on the first failed assertion. A partial list cannot establish that the remaining examples passed.

## Check the failure as well as the answer

Try [the missed pulse](../docs/checks/hidden_pulse.md). The [result file](../docs/checks/results/hidden_pulse.txt) shows a complete passing row, followed by a single substitution and the assertion it should trip.

1. Run the original example first. Use the output order to identify the two regular grids and the estimate with additional samples.
2. In a separate disposable copy, replace only the indicated line in the example. Leave the assertion unchanged. Start a fresh MATLAB session in that copy.
3. Run the following block. The identifier must match. A missing function, syntax error or successful return leaves the negative check unresolved.

```matlab
addpath('examples')
caught = '';
try
    hidden_pulse();
catch problem
    caught = problem.identifier;
end
assert(strcmp(caught,'hidden_pulse:check'))
```

4. Discard the altered copy. Run the original from a fresh session again. For another example, replace the function name and identifier together.

The PASS rows record numerical output from the unmodified suite. REJECT rows summarize the captured exception identifiers in separate controlled runs. The regular runner prints only the PASS rows. A rejection establishes sensitivity to that one edit. Some edits replace one method with its comparator, so also inspect the independent reference in the function.

## What the manual workflow covers

The [workflow](../.github/workflows/verify-numerical-comparisons.yml) requires manual dispatch and a self-hosted runner labelled `matlab`. The environment must support checkout, a licensed noninteractive MATLAB invocation and the shell utilities used for counting rows. Use an isolated, trusted runner with a clean workspace. Inspect the selected revision before running code on that host.

The job runs the unchanged suite, checks total and distinct counts and prints the MATLAB version in another process. It does not run the changed examples, validate documentation links or compare the recorded result files. It does not run automatically on a push or pull request. A queued job supplies no numerical evidence.

The job redirects both output streams to a workspace file. That file can include diagnostics and paths. Inspect failures locally, keep raw logs private and discard the temporary workspace after review. Only share sanitized results. No hosted runner or artifact storage is required for the local procedure.
