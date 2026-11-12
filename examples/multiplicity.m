function result = multiplicity()
% Restore rapid convergence at a repeated root.
% A repeated zero slows the standard tangent update. Scale the correction only when multiplicity is known. Incorrect scaling can overshoot a simple zero.
x = 6;
f = (x-2)^2;
d = 2*(x-2);
plain = x-f/d;
modified = x-2*f/d;
result = [abs(plain-2) abs(modified-2)];
assert(isequal(result,[2 0]), ...
    'multiplicity:check', 'Ordinary Newton halves the distance while a double-root correction reaches the target immediately.');
end
