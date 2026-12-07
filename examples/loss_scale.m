function result = loss_scale()
% Compare logarithmic and additive fitting losses.
% Logging positive responses changes the loss. Score each constant fit in both spaces. Reject log loss when zero readings matter.
y = [2;3;4;24];
level = [mean(y) exp(mean(log(y)))];
linear = sum((y-level).^2);
logged = sum((log(y)-log(level)).^2);
result = [level linear logged];
assert(linear(1) < linear(2) && logged(2) < logged(1), ...
    'loss_scale:check', 'Each optimum wins in its own units and loses in the other.');
end
