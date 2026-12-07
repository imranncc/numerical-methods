function result = orthogonal_error()
% Check least squares residuals against every design column.
% A zero mean residual verifies only the intercept. Check all design directions. Weighted fits require the corresponding inner product.
x = (-2:2)';
A = [ones(size(x)) x];
y = [3;6;7;10;14];
flat = y-mean(y);
r = y-A*(A\y);
result = [abs(sum(flat)) norm(A'*flat) norm(A'*r)];
assert(result(1) < 1e-12 && result(2) > 1 && result(3) < 1e-11, ...
    'orthogonal_error:check', 'An incorrect flat fit passes the mean check and fails slope orthogonality.');
end
