function result = reuse_nodes()
% Count only new evaluations on a refined quadrature grid.
% Reusing a parent estimate halves sampling work for deterministic functions. Cache invalidation matters for time-varying signals.
f = @(t) cos(3*t);
old = 0:0.25:1;
mid = old(1:end-1)+0.125;
estimate = trapz(old,f(old))/2+sum(f(mid))/8;
full = 0:0.125:1;
result = [numel(mid) numel(full) estimate trapz(full,f(full))];
assert(result(1) == 4 && result(2) == 9 && abs(result(3)-result(4)) < 1e-14, ...
    'reuse_nodes:check', 'Four old panels need only four new midpoint calls to match a fresh nine-node sum.');
end
