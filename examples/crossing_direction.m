function result = crossing_direction()
% Estimate a period from crossings in the same direction.
% Mixing rising and falling roots halves a period. Filter by direction and interpolate between samples. A tangency requires different event logic.
t = 0:0.13:14;
y = sin(pi*(t-0.37)/2);
j = find(y(1:end-1).*y(2:end) < 0);
times = t(j)-0.13*y(j)./(y(j+1)-y(j));
rise = times(y(j)<0);
result = [mean(diff(times)) mean(diff(rise))];
assert(abs(result(1)-2) < 0.01 && abs(result(2)-4) < 0.01, ...
    'crossing_direction:check', 'All crossings suggest two seconds while rising crossings recover four within 0.01 seconds.');
end
