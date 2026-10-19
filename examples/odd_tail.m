function result = odd_tail()
% Keep the last strip on an odd panel grid.
% For an odd panel count, combine a two-panel rule and a three-panel rule. Splitting the stencil complicates indexing. Prefer a uniform even mesh when sampling is free.
x = 0:5;
y = x.^3;
first = y(1:3)*[1;4;1]/3;
mixed = first+3*y(3:6)*[1;3;3;1]/8;
fallback = y(1:5)*[1;4;2;4;1]/3+mean(y(5:6));
result = [mixed fallback];
assert(abs(mixed-625/4) < 1e-12 && fallback-mixed > 1, ...
    'odd_tail:check', 'The mixed rule integrates a cubic to 1e-12 while a trapezoid tail adds visible bias.');
end
