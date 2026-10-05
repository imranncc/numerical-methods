function result = estimate_area()
% Check a refinement estimate against an exact integral.
% Using the entire grid difference exaggerates fine error. Scale by the expected second order factor and verify the regime before reuse on rough signals.
for k = 1:3
    x = linspace(0,1,8*2^(k-1)+1);
    z(k) = trapz(x,exp(-2*x));
end
gap = abs(diff(z));
actual = abs(z(3)-(1-exp(-2))/2);
result = [gap actual];
assert(abs(gap(1)/gap(2)-4) < 0.03 && abs(gap(2)/3/actual-1) < 0.01, ...
    'estimate_area:check', 'The ratio sits near four and the scaled estimate tracks true error within one percent.');
end
