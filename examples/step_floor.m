function result = step_floor()
% Find where a smaller derivative step loses the signal.
% A very short step can sample the same point twice. Compare three scales against an analytic derivative. Repeat the sweep when the input scale changes.
h = 2.^[-2 -16 -60];
slope = (sin(2+h)-sin(2-h))./(2*h);
err = abs(slope-cos(2));
result = [err];
assert(err(2) < 1e-9 && err(1) > 1e-4 && slope(3) == 0, ...
    'step_floor:check', 'The middle central difference beats both endpoints and the smallest returns zero.');
end
