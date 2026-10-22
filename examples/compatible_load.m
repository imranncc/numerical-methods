function result = compatible_load()
% Distinguish a redundant constraint from a conflicting load.
% Rank loss alone cannot distinguish many solutions from none. Compare augmented ranks. Near-dependent noisy rows require a tolerance review.
A = [2 4;3 6];
b = [6;9];
c = [6;8];
result = [rank(A) rank([A b]) rank([A c])];
assert(isequal(result,[1 1 2]), ...
    'compatible_load:check', 'The compatible load leaves rank one and the conflicting load raises it to two.');
end
