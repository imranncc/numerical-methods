function result = refine_slope()
% Cancel the leading bias in a symmetric slope.
% A second stencil costs two samples. Extrapolate only in the smooth regime. Drop it if noise dominates.
h = [1/4 1/8];
d = (exp(h)-exp(-h))./(2*h);
corrected = (4*d(2)-d(1))/3;
result = [abs(d-1) abs(corrected-1)];
assert(abs(corrected-1) < abs(d(2)-1)/100 && abs(corrected-1) < 1e-5, ...
    'refine_slope:check', 'Fourth order correction reduces fine error by over 100 times.');
end
