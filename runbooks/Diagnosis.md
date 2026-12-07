# Diagnose a mismatch

1. Start in a fresh copy. Record `version` and `computer`. Check the current folder and run `which review_cases -all` locally. Stop if the selected function comes from elsewhere.
2. Run `review_cases`. If a case stops, add the examples folder and run that function alone with `dbstop if error`. Inspect `result` against the formula in the decision guide. Use `dbquit` to exit debug mode and `dbclear if error` to remove the breakpoint.
3. Check input scale, units and sign before changing tolerance. For the pulse, list the nodes around 43/128. For flow, inspect held-out error separately from training error. A smaller printed residual is insufficient evidence of recovery.
4. Restore the unchanged example in a disposable copy. Repeat the focused call and the full runner. Stop on nonfinite output, missing cases or an unexplained threshold crossing. Share only synthetic values, version and architecture.

## Missing or unexpected examples

Check that expected.txt is present and contains 72 unique names. Compare with the examples folder before executing anything. If a file is missing, restore it from the reviewed copy. Never edit the list to bypass a mismatch. For a path collision, start from a fresh trusted directory without the conflicting function. Recheck the original numerical result before changing the model.
