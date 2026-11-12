function result = coupled_step()
% Check Jacobian orientation in a coupled correction.
% Transposition goes unnoticed on symmetric systems. Use a nonsymmetric derivative and a directional check. Revisit finite differences for noisy evaluations.
F = @(x) [x(1)^2+8*x(2)-12; x(1)-x(2)^2-1];
x = [2.1;0.9];
J = [2*x(1) 8;1 -2*x(2)];
v = [1;-2];
h = 1e-6;
result = [norm((F(x+h*v)-F(x))/h-J*v) norm(F(x-J\F(x))) norm(F(x-J'\F(x))) norm(F(x))];
assert(result(1) < 1e-5 && result(2) < result(4) && result(3) > result(4), ...
    'coupled_step:check', 'The directional mismatch stays below 1e-5 and only the correct solve reduces the residual.');
end
