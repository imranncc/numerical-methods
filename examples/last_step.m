function result = last_step()
% Land on a requested time with a shortened final step.
% Repeated fixed steps can cross the reporting time. Shorten the remainder and preserve the requested horizon. Dense output is preferable for many queries.
t = 0;
y = 0;
for k = 1:4
    h = min(0.3,1-t);
    y = y+2*h;
    t = t+h;
end
result = [t y h];
assert(abs(t-1) < 1e-14 && abs(y-2) < 1e-14 && abs(h-0.1) < 1e-14, ...
    'last_step:check', 'Four advances land at one and recover the exact constant rate integral.');
end
