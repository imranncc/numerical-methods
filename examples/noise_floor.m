function result = noise_floor()
% Bound slope error from bounded sample noise.
% Shorter stencils amplify measurement error even in exact arithmetic. Compare a worst-case perturbation with its analytic envelope. Random errors need a different model.
h = [0.2 0.02];
noise = 1e-5;
d = ((3*h+noise)-(-3*h-noise))./(2*h);
err = abs(d-3);
result = [err noise./h];
assert(max(abs(err-noise./h)) < 1e-13 && abs(err(2)/err(1)-10) < 1e-8, ...
    'noise_floor:check', 'A tenfold reduction in spacing amplifies opposite endpoint errors tenfold.');
end
