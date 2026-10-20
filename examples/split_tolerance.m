function result = split_tolerance()
% Allocate a global error budget across subintervals.
% Accepting the full tolerance on both halves can overspend the total. Divide it conservatively and refine failed pieces. Reallocate if work is strongly asymmetric.
tol = 0.2;
x = [0 1 2];
f = @(z) z.^2;
local = (f(x(1:2))+f(x(2:3)))/2-diff(x.^3)/3;
fine = 0:0.5:2;
adjusted = abs(trapz(fine,f(fine))-8/3);
result = [local sum(local) adjusted];
assert(all(local < tol) && all(local > tol/2) && sum(local) > tol && adjusted < tol, ...
    'split_tolerance:check', 'Each local error passes alone but their sum exceeds the limit until both pieces are refined.');
end
