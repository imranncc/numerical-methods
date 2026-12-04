function result = center_clock()
% Center calibration times before estimating a slope.
% Raw timestamps inflate the design condition number. Keep the origin with the coefficients. Revisit scaling if time spans several orders of magnitude.
t = 1e6+(0:6)';
A = [ones(size(t)) t];
B = [A(:,1) t-mean(t)];
y = 9+0.25*(t-t(1));
fit = B\y;
result = [cond(A) cond(B) fit'];
assert(cond(A)/cond(B) > 1e6 && abs(fit(2)-0.25) < 1e-10 && abs(fit(1)-9.75) < 1e-10, ...
    'center_clock:check', 'Centering cuts conditioning by over a million and recovers the slope to 1e-10.');
end
