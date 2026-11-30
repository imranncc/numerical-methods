function result = decay_stability()
% Separate accuracy from stability on a fast decay.
% A large explicit step grows a dissipative mode. Backward Euler damps it but still incurs amplitude error. Reduce spacing for waveform fidelity.
z = -3;
explicit = (1+z)^4;
implicit = (1/(1-z))^4;
exact = exp(4*z);
result = [explicit implicit exact];
assert(explicit > 10 && implicit < 0.01 && implicit-exact > 1e-3, ...
    'decay_stability:check', 'The explicit magnitude grows past ten and the implicit value decays without matching the exact amplitude.');
end
