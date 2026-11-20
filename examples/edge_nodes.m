function result = edge_nodes()
% Compare interpolation error near the ends of an interval.
% Equal spacing can amplify edge errors. Cluster nodes where acquisition is flexible. Check another mesh before extrapolating to measured grids.
f = @(x) 1./(1+16*x.^2);
q = linspace(-1,1,801);
grids = {linspace(-1,1,11),cos((0:10)*pi/10)};
for k = 1:2
    x = grids{k};
    model = polyfit(x,f(x),10);
    err(k) = max(abs(polyval(model,q)-f(q)));
end
result = [err];
assert(err(1) > 2*err(2) && err(2) < 0.2, ...
    'edge_nodes:check', 'Cosine nodes reduce peak error by at least a factor of two on the dense grid.');
end
