function result = rk_order()
% Verify fourth order decay error under mesh refinement.
% A single endpoint can hide an incorrect stage weight. Measure global convergence before roundoff dominates. Recheck for discontinuous right sides.
for j = 1:3
    n = 8*2^(j-1);
    h = 1/n;
    y = 1;
    for k = 1:n
        a = -y;
        b = -(y+h*a/2);
        c = -(y+h*b/2);
        d = -(y+h*c);
        y = y+h*(a+2*b+2*c+d)/6;
    end
    err(j) = abs(y-exp(-1));
end
ratio = err(1:2)./err(2:3);
result = [err ratio];
assert(all(ratio > 15 & ratio < 19) && err(3) < 1e-8, ...
    'rk_order:check', 'Doubling steps twice reduces endpoint errors by factors between 15 and 19.');
end
