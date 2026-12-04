function result = orbit_energy()
% Measure energy drift across many oscillator steps.
% Simultaneous Euler updates add energy. Sequential velocity and position updates bound drift in this oscillator. Monitor phase separately over long runs.
h = 0.1;
x = 1;
v = 0;
for k = 1:600
    v = v-h*x;
    x = x+h*v;
    energy(k) = x^2+v^2;
end
growth = (1+h^2)^600;
result = [growth max(abs(energy-1))];
assert(growth > 100 && result(2) < 0.06, ...
    'orbit_energy:check', 'After 600 steps explicit energy grows over a hundredfold while sequential energy stays within six percent throughout.');
end
