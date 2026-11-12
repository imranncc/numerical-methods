function result = cycle_guard()
% Detect a Newton cycle before exhausting the step budget.
% Alternating iterates can satisfy a return-to-start check. Require a small residual before accepting a repeat. Noisy cycles need a proximity rule.
f = @(x) x.^3-2*x+2;
x = 0;
for k = 1:2
    x(k+1) = x(k)-f(x(k))/(3*x(k)^2-2);
end
repeated = x(3) == x(1);
accepted = repeated && abs(f(x(3))) < 1e-9;
result = [x repeated accepted];
assert(repeated && x(2) ~= x(1) && ~accepted, ...
    'cycle_guard:check', 'The third state repeats the first with a nonzero residual.');
end
