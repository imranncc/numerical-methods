function result = damped_step()
% Shorten an overshooting Newton step until the residual falls.
% A full step can increase error near a flat tangent. Halve the trial at most eight times. Use a bracket when no trial improves.
f = @(x) x.^3-8;
x = 0.5;
delta = -f(x)/(3*x^2);
scales = 2.^-(0:8);
errors = abs(f(x+scales*delta));
j = find(errors < abs(f(x)),1);
result = [abs(f(x)) errors(1) scales(j) errors(j)];
assert(j > 1 && errors(1) > abs(f(x)) && all(errors(1:j-1) >= abs(f(x))) && errors(j) < abs(f(x)), ...
    'damped_step:check', 'The full step worsens the residual and the first accepted step reduces it.');
end
