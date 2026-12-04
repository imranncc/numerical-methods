function result = rank_guard()
% Reject a calibration with indistinguishable slopes.
% Repeated inputs allow many exact fits. Check numerical rank before interpreting coefficients. Introduce a noise threshold for near duplicates.
A = [ones(4,1) 3*ones(4,1)];
models = [5 -1; 0 2];
training = A*models;
future = [1 4]*models;
result = [rank(A) norm(diff(training,1,2)) abs(diff(future))];
assert(isequal(result,[1 0 2]), ...
    'rank_guard:check', 'Two slopes agree on training data but disagree by two units at a new setting.');
end
