function result = late_swap()
% Carry early multipliers through a later row exchange.
% A second pivot moves earlier multipliers as well as the active block. Preserve the full permutation. Recheck when using packed factors.
A = [8 2 0; 4 1 1; 2 5 3];
[L,U,P] = lu(A);
stale = L;
stale([2 3],1) = stale([3 2],1);
result = [norm(P*A-L*U,inf) norm(P*A-stale*U,inf) P(2,3)];
assert(result(1) < 1e-12 && result(2) > 1 && result(3) == 1, ...
    'late_swap:check', 'The correct factor identity holds and undoing only the first multiplier swap breaks it.');
end
