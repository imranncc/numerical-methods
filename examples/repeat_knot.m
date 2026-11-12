function result = repeat_knot()
% Distinguish duplicate readings from contradictory knots.
% A divided difference cannot use repeated abscissas without derivative data. Merge identical observations only. Handle real scatter as a fitting problem.
x = [0 1 1 2];
y = [2 4 4 6;2 4 7 6];
same = diff(x)==0;
conflict = any(diff(y,1,2) ~= 0 & same,2);
result = [double(conflict')];
assert(isequal(conflict,[false;true]), ...
    'repeat_knot:check', 'Two identical readings collapse and two unequal ones raise a conflict flag.');
end
