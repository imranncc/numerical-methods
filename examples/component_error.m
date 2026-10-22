function result = component_error()
% Expose a missed small equation behind a large load.
% Normwise error can hide a completely wrong channel. Check each nonzero equation scale. Zero rows require a separate absolute threshold.
A = diag([1e12 1]);
b = [1e12;1];
trial = [1;0];
r = abs(A*trial-b);
result = [norm(r,inf)/norm(b,inf) max(r./abs(b))];
assert(result(1) < 1e-9 && result(2) == 1, ...
    'component_error:check', 'The normwise ratio falls below 1e-9 while one channel loses its entire signal.');
end
