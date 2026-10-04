function result = safe_length()
% Compute a finite vector length when squaring overflows.
% Direct squares exceed the representable range. Scaling in hypot costs an extra normalization. Revisit for arbitrary dimension.
u = 1e200;
naive = sqrt((3*u)^2+(4*u)^2);
ratio = hypot(3*u,4*u)/u;
result = [isinf(naive) ratio];
assert(isinf(naive) && abs(ratio-5) < 1e-14, ...
    'safe_length:check', 'The direct norm overflows while the scaled length agrees with the 3–4–5 ratio.');
end
