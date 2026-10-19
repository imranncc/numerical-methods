function result = hidden_pulse()
% Expose false convergence on nested sample grids.
% Two grids can miss the same narrow pulse. Add a shifted probe or known boundary nodes. Revisit the sampling budget if no width bound exists.
pulse = @(t) max(0,1-abs(128*t-43));
a = 0:1/16:1;
b = 0:1/32:1;
c = sort([b (42:44)/128]);
result = [trapz(a,pulse(a)) trapz(b,pulse(b)) trapz(c,pulse(c))];
assert(all(result == [0 0 1/128]), ...
    'hidden_pulse:check', 'Both grids return zero yet peak-aware nodes recover area 1/128.');
end
