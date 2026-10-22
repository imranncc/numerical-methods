function result = factor_choice()
% Check definiteness before trusting a Cholesky solve.
% Symmetry alone permits negative energy directions. Inspect the factorization status before using a triangular solve. Pivoted methods still handle indefinite matrices.
A = [3 1;1 3];
B = [1 3;3 1];
[R,p] = chol(A);
[~,q] = chol(B);
result = [p q norm(R'*R-A) rcond(B)];
assert(p == 0 && q > 0 && result(3) < 1e-12 && result(4) > 0.1, ...
    'factor_choice:check', 'Only the positive operator accepts Cholesky while the other remains invertible.');
end
