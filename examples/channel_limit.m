function result = channel_limit()
% Protect a small state from a dominant error scale.
% One global norm masks small variables. Normalize each channel before taking a maximum. Separate units demand individual absolute tolerances.
y = [1e5 0.01];
e = [0.1 1e-4];
limit = 1e-3*abs(y);
aggregate = max(e)/max(limit);
worst = max(e./limit);
result = [aggregate worst];
assert(aggregate < 1 && abs(worst-10) < 1e-12, ...
    'channel_limit:check', 'The aggregate test accepts a step that exceeds the small channel limit by a factor of ten.');
end
