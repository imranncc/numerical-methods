function result = precision_budget()
% Measure the effect of reducing sensor precision.
% A small offset survives in double but disappears in single. Subtract the baseline before storage if available. A changing baseline needs separate metadata.
base = 2^18;
offset = 2^-8;
raw = double(single(base+offset))-base;
centered = double(single((base+offset)-base));
result = [raw centered];
assert(raw == 0 && centered == offset, ...
    'precision_budget:check', 'Single storage loses the raw offset and retains the centered one exactly.');
end
