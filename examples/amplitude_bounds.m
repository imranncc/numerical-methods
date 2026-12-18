function result = amplitude_bounds()
% Bound an inverse lookup using a fictional decreasing amplitude table.
cycles = [100 1000 10000];
mpa = [8 4 2];
query = 3;
bounds = bracket(cycles,mpa,query);
assert(isequal(bounds,[1000 10000]),'amplitude_bounds:check', ...
    'An interpolated count cannot replace the two enclosing samples.');

% Check two different continuous curves through the same three samples.
crossings = [2000 8000];
for count = crossings
    x = [cycles(1:2) count cycles(3)];
    y = [mpa(1:2) query mpa(3)];
    assert(all(diff(x)>0) && all(diff(y)<0),'amplitude_bounds:order', ...
        'Each segment must have a strictly negative slope.');
    curve = @(t) interp1(x,y,t,'linear');
    assert(isequal(curve(cycles),mpa) && curve(count)==query && ...
        curve(count-1)>query && curve(count+1)<query, ...
        'amplitude_bounds:witness','Check the samples and both sides of the crossing.');
end
for k = 1:numel(mpa)
    assert(isequal(bracket(cycles,mpa,mpa(k)),[cycles(k) cycles(k)]), ...
        'amplitude_bounds:knot','A sampled amplitude fixes one count.');
end
for outside = [1 9]
    caught = '';
    try
        bracket(cycles,mpa,outside);
    catch problem
        caught = problem.identifier;
    end
    assert(strcmp(caught,'amplitude_bounds:outside'), ...
        'amplitude_bounds:range','Reject queries beyond either end.');
end
result = [bounds crossings];
end

function pair = bracket(x,y,q)
% The fixed table has increasing counts and decreasing amplitudes.
if q < y(end) || q > y(1)
    error('amplitude_bounds:outside','Query outside the sampled range.');
end
left = find(y>=q,1,'last');
right = find(y<=q,1,'first');
pair = x([left right]);
end
