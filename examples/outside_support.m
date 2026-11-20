function result = outside_support()
% Flag unsupported predictions beyond observed knots.
% Unmarked extrapolation can turn positive samples into negative estimates. Return a validity mask and report only in-domain predictions. Extrapolation needs a physical model.
x = [0 1 2];
y = [4 3 1];
q = [2 3];
valid = q >= min(x) & q <= max(x);
extended = interp1(x,y,q,'linear','extrap');
result = [valid extended];
assert(isequal(valid,[true false]) && extended(1) == 1 && extended(2) < 0, ...
    'outside_support:check', 'The boundary is accepted and the next timestamp is rejected despite a finite extension.');
end
