function result = weight_scale()
% Whiten observations by their standard deviations.
% An unreliable reading can dominate an unweighted estimate. Divide equations by standard deviation once. Unknown or correlated errors need a different weighting model.
y = [10;10;40];
sigma = [1;1;10];
level = (1./sigma)\(y./sigma);
reference = sum(y./sigma.^2)/sum(1./sigma.^2);
result = [mean(y) level reference];
assert(abs(level-reference) < 1e-12 && level < 11 && mean(y) == 20, ...
    'weight_scale:check', 'Whitening agrees with the inverse variance mean and pulls the estimate below 11.');
end
