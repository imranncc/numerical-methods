function result = absolute_floor()
% Keep an absolute error floor through zero crossings.
% Relative tolerances vanish at zero. A per-component floor makes the decision finite. Choose floors from meaningful resolution in physical data.
state = [0 200];
err = [1e-9 0.01];
rel = 1e-4*abs(state);
scale = max(rel,1e-8);
result = [err./scale all(err <= rel)];
assert(all(err <= scale) && ~all(err <= rel) && all(isfinite(result)), ...
    'absolute_floor:check', 'A near-zero channel passes the mixed threshold and fails a purely relative test.');
end
