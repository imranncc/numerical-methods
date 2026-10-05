function result = sample_clock()
% Respect uneven sample times when integrating a ramp.
% A unit grid biases accumulated volume. Require measured timestamps and audit their order if samples come from a device.
t = [0 0.25 1 3];
rate = 3+2*t;
uniform = trapz(rate);
timed = trapz(t,rate);
result = [uniform timed];
assert(timed == 18 && abs(uniform-18) > 1, ...
    'sample_clock:check', 'Time weights recover 18 litres and constant spacing misses by more than one litre.');
end
