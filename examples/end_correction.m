function result = end_correction()
% Correct trapezoid bias with endpoint derivatives.
% Known boundary slopes remove cubic bias without more interior evaluations. Noisy boundary derivatives may cost more than another panel.
t = linspace(1,3,9);
h = t(2)-t(1);
raw = trapz(t,t.^3);
corrected = raw-h^2*(27-3)/12;
result = [raw corrected];
assert(abs(raw-20) > 0.01 && abs(corrected-20) < 1e-12, ...
    'end_correction:check', 'The correction integrates a cubic to 1e-12 while the uncorrected bias exceeds 0.01.');
end
