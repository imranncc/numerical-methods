function result = holdout_leak()
% Keep a repeated setting out of a validation split.
% Splitting repeated settings by row leaks identical predictors. Hold out a whole setting to test interpolation. Group by device instead for transfer across devices.
x = [0 0 1 1 2 2];
y = x.^2;
train = 1:2:5;
seen = interp1(x(train),y(train),x(2:2:6));
keep = [1 5];
unseen = interp1(x(keep),y(keep),1);
result = [norm(seen-y(2:2:6)) abs(unseen-1)];
assert(isequal(result,[0 1]), ...
    'holdout_leak:check', 'A duplicate-based split reports zero error while a held-out setting misses by one.');
end
