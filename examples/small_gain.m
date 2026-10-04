function result = small_gain()
% Preserve tiny gains near one.
% Direct subtraction loses a small response. Rationalization adds a division and assumes a positive radicand. Recheck for complex inputs.
u = 2^-56;
direct = sqrt(1+u)-1;
stable = u/(sqrt(1+u)+1);
result = [direct stable];
assert(direct == 0 && abs(stable-u/2) <= eps(u/2), ...
    'small_gain:check', 'Direct zero versus a positive gain within one spacing of u/2.');
end
