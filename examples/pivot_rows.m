function result = pivot_rows()
% Apply row swaps to the right side of a linear solve.
% Reordering coefficients alone changes the system. Retain the permutation at extra storage cost. Prefer index vectors for large matrices.
A = [0 3 1; 5 1 0; 2 0 4];
x = [-1; 2; 3];
b = A*x;
[L,U,P] = lu(A);
good = U\(L\(P*b));
bad = U\(L\b);
result = [norm(good-x,inf) norm(A*bad-b,inf)];
assert(result(1) < 1e-12 && result(2) > 1, ...
    'pivot_rows:check', 'The permuted solve recovers the known state and skipping the swap leaves a residual above one.');
end
