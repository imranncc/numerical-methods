function result = log_increment()
% Measure small logarithmic changes without rounding away the input.
% Adding one hides signed drift. Use log1p while the original increment is available. Reconsider for already aggregated ratios.
u = [-1 1]*2^-57;
plain = log(1+u);
retained = log1p(u);
result = [plain retained];
assert(all(plain == 0) && all(abs(retained-u) <= eps(abs(u))), ...
    'log_increment:check', 'Both plain logs vanish while the signed pair survives to one spacing.');
end
