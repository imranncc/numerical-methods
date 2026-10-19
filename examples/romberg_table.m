function result = romberg_table()
% Eliminate two successive powers of quadrature error.
% A second extrapolation column cancels quartic bias at the cost of nested refinements. Stop when smooth even-power behavior fails.
for k = 1:3
    x = linspace(0,2,2^k+1);
    t(k) = trapz(x,x.^4);
end
s = (4*t(2:3)-t(1:2))/3;
r = (16*s(2)-s(1))/15;
result = [t s r];
assert(abs(s(2)-6.4) > 1e-4 && abs(r-6.4) < 1e-12, ...
    'romberg_table:check', 'A quartic retains error after one column and reaches 6.4 after two.');
end
