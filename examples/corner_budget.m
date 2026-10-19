function result = corner_budget()
% Split a sharp corner before spending more samples.
% Uniform refinement misses an off-grid kink. A known breakpoint saves samples but requires location metadata. Reopen for an unknown onset.
k = 0.31;
grid = linspace(0,1,17);
nodes = [0 k 1];
truth = (k^2+(1-k)^2)/2;
coarse = trapz(grid,abs(grid-k));
split = trapz(nodes,abs(nodes-k));
result = [coarse split truth];
assert(abs(split-truth) < 1e-14 && abs(coarse-truth) > 1e-5, ...
    'corner_budget:check', 'Three targeted nodes beat 17 uniform nodes by more than 1e-5 absolute area.');
end
