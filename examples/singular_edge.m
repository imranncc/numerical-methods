function result = singular_edge()
% Remove an endpoint singularity before sampling.
% A direct endpoint evaluation diverges. Substitute x = u squared and extend the simplified integrand at zero. Other singularities need their own mapping.
x = linspace(0,4,17);
direct = 1./sqrt(x);
u = linspace(0,2,17);
area = trapz(u,2*ones(size(u)));
result = [any(isinf(direct)) area];
assert(result(1) == 1 && abs(area-4) < 1e-14, ...
    'singular_edge:check', 'The original grid includes infinity while the transformed grid recovers area four.');
end
