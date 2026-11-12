function result = scaled_stop()
% Reject a tiny step with a large residual.
% An absolute step threshold ignores steep scaling. Evaluate the residual before declaring success. Scale the two tests independently when units change.
f = @(x) exp(1e12*x)-10;
step = -f(0)/1e12;
residual = abs(f(step));
accept = abs(step) < 1e-9 && residual < 1e-6;
result = [step residual accept];
assert(abs(step) < 1e-9 && residual > 1 && ~accept, ...
    'scaled_stop:check', 'A correction below 1e-9 leaves a residual above one.');
end
