function result = stiff_modes()
% Keep a fast component from corrupting a slow decay.
% Step selection based on the slow mode alone misses an unstable fast component. Treat the fast equation implicitly. Reassess splitting when modes couple.
h = 0.1;
slow = (1-h)^10;
fast = 1e-5*(1-50*h)^10;
damped = 1e-5/(1+50*h)^10;
result = [slow fast damped];
assert(abs(slow-exp(-1)) < 0.03 && fast > 1 && damped < 1e-10, ...
    'stiff_modes:check', 'The slow state stays near its reference while explicit fast stepping amplifies tiny initial data above one.');
end
