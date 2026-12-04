function result = perturbation_growth()
% Separate initial state sensitivity from solver error.
% Nearby trajectories can diverge even with an exact update. Propagate a known perturbation alongside the state. Nonlinear saturation limits the linear prediction.
u = 2^-30;
x = [1 1+u];
for k = 1:10
    x = 2*x;
    gap(k) = diff(x);
end
normalized = gap./(2.^(1:10));
result = [gap(end)/u max(abs(normalized-u))];
assert(result(1) == 1024 && result(2) == 0, ...
    'perturbation_growth:check', 'The same perturbation grows 1024 times under an exact doubling map while normalized growth stays constant.');
end
