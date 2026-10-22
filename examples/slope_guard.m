function result = slope_guard()
% Stop a root update when its sampled slope vanishes.
% A forward step can straddle a turning point. Stop before division and retry at a smaller scale. Require a bracket if slope recovery fails.
f = @(x) x.^2-0.16;
x = -0.5;
h = [1 0.125];
d = (f(x+h)-f(x))./h;
ok = isfinite(d) & d ~= 0;
trial = x-f(x)./d(ok);
result = [d trial];
assert(isequal(ok,[false true]) && isfinite(trial) && abs(f(trial)) < abs(f(x)), ...
    'slope_guard:check', 'The first slope vanishes and the shorter probe gives a finite update with a lower residual.');
end
