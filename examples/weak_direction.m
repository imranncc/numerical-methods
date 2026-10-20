function result = weak_direction()
% Show how a small residual can hide a large state error.
% Residuals measure equation mismatch. Compare with a known state when conditioning is poor. Real data needs an uncertainty model instead.
A = [1 1; 1 1+2^-36];
x = [3;4];
trial = x+[1;-1];
result = [norm(A*trial-A*x,inf) norm(trial-x,inf) rcond(A)];
assert(result(1) < 1e-9 && result(2) == 1 && result(3) < 1e-10, ...
    'weak_direction:check', 'Residual below 1e-9 coexists with a unit solution error.');
end
