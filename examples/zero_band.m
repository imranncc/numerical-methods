function result = zero_band()
% Recover from a zero leading pivot in a banded solve.
% A stopped Thomas sweep need not imply a singular operator. Pay for pivoting when the first diagonal vanishes. Reject genuinely singular systems separately.
A = [0 2 0; 1 4 1; 0 1 2];
b = [-2;1;5];
stalled = A(1,1) == 0;
x = A\b;
result = [stalled rcond(A) norm(x-[2;-1;3],inf)];
assert(stalled && result(2) > 0.01 && result(3) < 1e-12, ...
    'zero_band:check', 'The leading diagonal vanishes yet the unique known profile is recovered.');
end
