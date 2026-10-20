function result = reuse_factors()
% Solve several loads with one triangular factor pair.
% Reusing a factor pair saves repeated elimination only for a fixed operator. Keep loads as columns. Refactor when any coefficient changes.
A = [6 -2; 3 7];
X = [1 4; 2 -1];
[L,U,P] = lu(A);
solve = @(b) U\(L\(P*b));
B = A*X;
changed = A+eye(2);
result = [norm(solve(B)-X,inf) norm(solve(changed*X)-X,inf)];
assert(result(1) < 1e-12 && result(2) > 0.1, ...
    'reuse_factors:check', 'Both loads recover within 1e-12 and a stale factorization fails on the changed operator.');
end
