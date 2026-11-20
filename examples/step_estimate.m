function result = step_estimate()
% Scale a step doubling estimate for the accepted trajectory.
% The raw discrepancy mixes two local errors. Divide by the order-dependent factor for the refined result. Verify asymptotic behavior before adapting.
step = @(h) 1+h+h^2/2;
h = 0.04;
coarse = step(h);
fine = step(h/2)^2;
delta = abs(coarse-fine);
actual = abs(exp(h)-fine);
estimate = delta/3;
result = [delta estimate actual];
assert(abs(estimate/actual-1) < 0.05 && delta > 2*actual, ...
    'step_estimate:check', 'The scaled estimate predicts fine error within five percent and the full difference overstates it.');
end
