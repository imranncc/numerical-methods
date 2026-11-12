function result = bracket_limit()
% Separate interval exhaustion from a verified root.
% A sign jump can fool bisection. Retain both interval width and residual. Scale tolerances before using physical units.
functionsToTry = {@(t) t.^2-5, @(t) 2*(t>=2.2)-1};
for k = 1:2
    f = functionsToTry{k};
    a = 2;
    b = 3;
    for j = 1:32
        m = (a+b)/2;
        if f(m) < 0
            a = m;
        else
            b = m;
        end
    end
    width(k) = b-a;
    residual(k) = abs(f(m));
end
result = [width residual];
assert(all(width < 1e-9) && residual(1) < 2e-9 && residual(2) == 1, ...
    'bracket_limit:check', 'Both intervals shrink below 1e-9 but only the continuous fixture reaches the residual threshold.');
end
