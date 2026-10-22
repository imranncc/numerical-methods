function result = tiny_pivot()
% Compare growth with and without a pivot exchange.
% Nonzero pivots can create huge multipliers. Compare growth before accepting unpivoted elimination. Structured positive systems may allow cheaper factors.
A = [2^-48 1; 1 1];
multiplier = A(2,1)/A(1,1);
raw = A(2,:)-multiplier*A(1,:);
[~,U,~] = lu(A);
result = [max(abs(raw)) max(abs(U(:)))];
assert(result(1) > 1e12 && result(2) <= 2, ...
    'tiny_pivot:check', 'Unpivoted growth exceeds a trillion while the pivoted factor stays bounded by two.');
end
