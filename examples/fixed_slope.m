function result = fixed_slope()
% Detect a divergent frozen slope iteration.
% A cached derivative saves evaluations but can amplify error near a root. Check the local contraction factor before reuse. Refresh the slope outside that neighborhood.
f = @(x) 6*(x-4);
x = 4.25;
slopes = [12 2];
next = x-f(x)./slopes;
gain = abs(next-4)/abs(x-4);
result = [gain];
assert(isequal(gain,[0.5 2]), ...
    'fixed_slope:check', 'One slope halves the error and the other doubles it.');
end
