function result = band_solve()
% Check a sparse three-band operator against a known profile.
% A symmetric fixture hides swapped bands. Store unequal bands sparsely and pay for indexed assembly. Recheck boundary rows for periodic endpoints.
n = 48;
A = spdiags(repmat([-1 5 -2],n,1),-1:1,n,n);
x = (1:n)';
b = 5*x-[0;x(1:end-1)]-2*[x(2:end);0];
result = [nnz(A) norm(A\b-x,inf) norm(A'\b-x,inf)];
assert(issparse(A) && result(1) == 3*n-2 && result(2) < 1e-11 && result(3) > 1, ...
    'band_solve:check', 'At most 3n-2 entries, error below 1e-11 and the transpose gives a visibly different profile.');
end
