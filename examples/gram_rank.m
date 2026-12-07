function result = gram_rank()
% Detect information lost when forming normal equations.
% The Gram matrix squares conditioning and can lose independent directions. Use a rectangular solve despite the extra factorization cost. Reassess with a noise model for weak directions.
u = 2^-28;
A = [1 1+u;1 1-u;1 1];
x = [3;-1];
b = A*x;
result = [rank(A) rank(A'*A) norm(A\b-x,inf)];
assert(result(1) == 2 && result(2) == 1 && result(3) < 1e-6, ...
    'gram_rank:check', 'The design retains two directions, its Gram matrix retains one and direct recovery stays within 1e-6.');
end
