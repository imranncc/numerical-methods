function result = scale_residual()
% Compare linear residuals across unit changes.
% Absolute thresholds depend on units. Normalize by the data and solution scales. Define a zero denominator policy before generalizing beyond nonzero loads.
A = [2 1; 1 4];
x = [1;1.00001];
b = [3;5];
for k = 1:2
    s = 10^(6*(k-1));
    raw(k) = norm((s*A)*x-s*b,inf);
    rel(k) = raw(k)/(norm(s*A,inf)*norm(x,inf)+norm(s*b,inf));
end
result = [raw rel];
assert(raw(1) < 1e-3 && raw(2) > 1 && abs(diff(rel)) < 1e-15, ...
    'scale_residual:check', 'Raw residuals differ by a million while normalized values agree within 1e-15.');
end
