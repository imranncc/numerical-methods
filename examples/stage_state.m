function result = stage_state()
% Propagate the predicted state into a midpoint step.
% A midpoint clock alone cannot update a state-dependent slope. Pay for the predictor and compare against the exponential solution. Stability still limits the step.
h = 0.25;
y = 1;
predict = y-h*y/2;
mid = y-h*predict;
euler = y-h*y;
result = [abs(mid-exp(-h)) abs(euler-exp(-h))];
assert(result(1) < 0.004 && result(2) > 0.02, ...
    'stage_state:check', 'At a quarter step midpoint error is below 0.004 while Euler error exceeds 0.02.');
end
