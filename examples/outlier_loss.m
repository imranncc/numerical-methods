function result = outlier_loss()
% Compare absolute and squared loss under an isolated spike.
% Squared loss pulls a constant model toward an isolated spike. A median resists a minority of outliers but discards magnitude information. Revisit if spikes are real events.
y = [4;5;5;6;65];
models = [median(y) mean(y)];
r = y-models;
l1 = sum(abs(r));
l2 = sum(r.^2);
result = [models l1 l2];
assert(l1(1) < l1(2) && l2(2) < l2(1), ...
    'outlier_loss:check', 'The median reduces absolute error while the mean reduces squared error.');
end
