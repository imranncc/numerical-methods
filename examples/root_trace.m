function result = root_trace()
% Track residuals through a finite difference root solve.
% An iteration count alone hides failure. Store a bounded residual trace with the initial state. Switch to a rolling window for long runs.
x = 1;
f = @(t) exp(t)-7;
r = abs(f(x));
k = 0;
while r(end) > 1e-10 && k < 12
    h = 1e-6;
    x = x-f(x)*h/(f(x+h)-f(x));
    k = k+1;
    r(k+1) = abs(f(x));
end
result = [x k r];
assert(k > 1 && k <= 12 && numel(r) == k+1 && r(2) > 1e-3 && r(end) <= 1e-10 && abs(x-log(7)) < 1e-10, ...
    'root_trace:check', 'One update misses tolerance, the bounded loop reaches log(7) and the trace includes every update.');
end
