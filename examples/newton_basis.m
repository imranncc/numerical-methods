function result = newton_basis()
% Evaluate divided differences in their shifted basis.
% Newton coefficients depend on the preceding nodes. Nested evaluation avoids expanding them into powers. Recompute the basis if the node order changes.
x = [1 3 6];
y = x.^2+x+3;
s = diff(y)./diff(x);
a = diff(s)/(x(3)-x(1));
q = 4;
nested = y(1)+(q-x(1))*(s(1)+(q-x(2))*a);
power = polyval([a s(1) y(1)],q);
result = [nested power];
assert(nested == 23 && power ~= 23, ...
    'newton_basis:check', 'The shifted evaluation gives 23 at four while the power interpretation fails.');
end
