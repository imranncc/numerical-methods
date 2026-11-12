function result = root_domain()
% Reject an extraneous root introduced by squaring.
% Transforming an equation can add candidates. Pay for a final substitution in the original domain. Preserve branch conditions for complex variables.
x = [-2 3];
transformed = x.^2-x-6;
original = sqrt(x+6)-x;
valid = abs(original) < 1e-12;
result = [transformed original valid];
assert(all(transformed == 0) && isequal(valid,[false true]), ...
    'root_domain:check', 'Two algebraic candidates satisfy the squared relation and only the positive branch survives.');
end
