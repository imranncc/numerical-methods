function result = paired_roots()
% Recover the small quadratic root from the product.
% The small positive branch subtracts nearly equal numbers. Use the product after finding the large root. A zero product needs its own branch.
b = 2^30;
d = sqrt(b^2-4);
large = (b+d)/2;
direct = (b-d)/2;
small = 1/large;
result = [direct small large*small];
assert(direct == 0 && small > 0 && abs(large*small-1) < 1e-14, ...
    'paired_roots:check', 'The direct small root vanishes but the reconstructed pair has product one.');
end
