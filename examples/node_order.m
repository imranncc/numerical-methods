function result = node_order()
% Preserve sample pairs when sorting interpolation nodes.
% Sorting abscissas alone silently changes the measured curve. Retain the index permutation. Resolve duplicate knots separately.
x = [4 0 2];
y = [13 1 7];
[t,p] = sort(x);
good = interp1(t,y(p),1);
bad = interp1(t,y,1);
result = [good bad];
assert(good == 4 && bad == 7, ...
    'node_order:check', 'Reordered pairs recover the ramp midpoint and detached readings give a different value.');
end
