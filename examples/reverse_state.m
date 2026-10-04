function result = reverse_state()
% Compare error growth in opposite recurrence directions.
% An unstable forward update multiplies seed error. Backward evaluation needs a terminal estimate. Reopen if only the initial condition is known.
forward = 1+eps(1);
backward = 1.5;
for k = 1:16
    forward = 8*forward-7;
    backward = (backward+7)/8;
end
result = [forward-1 backward-1];
assert(forward-1 > 0.01 && abs(backward-1) < 1e-12, ...
    'reverse_state:check', 'Starting one spacing high yields a forward error above 0.01 and a backward error below 1e-12.');
end
