function result = stage_clock()
% Advance the clock inside a midpoint evaluation.
% A frozen time argument passes autonomous tests. Include explicit time dependence when verifying internal stages. Use a higher order reference for nonlinear forcing.
f = @(t) 2*t+1;
h = 0.5;
start = 3;
mid = h*f(start+h/2);
frozen = h*f(start);
result = [mid frozen];
assert(mid == 3.75 && mid-frozen == 0.25, ...
    'stage_clock:check', 'The midpoint integrates a linear ramp exactly and the frozen clock misses by 0.25.');
end
