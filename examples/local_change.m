function result = local_change()
% Measure how far a changed knot affects the curve.
% A global polynomial spreads a local revision. Linear interpolation preserves remote segments at the expense of derivative continuity. Reconsider if slopes must be continuous.
x = 0:4;
q = 0.5;
for k = 1:2
    y = x+1;
    y(end) = y(end)+8*(k-1);
    local(k) = interp1(x,y,q);
    globalFit(k) = polyval(polyfit(x,y,4),q);
end
result = [diff(local) diff(globalFit)];
assert(result(1) == 0 && abs(result(2)) > 0.1, ...
    'local_change:check', 'A distant linear prediction stays fixed but the global polynomial moves.');
end
