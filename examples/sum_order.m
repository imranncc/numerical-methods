function result = sum_order()
% Recover small charges lost in a running total.
% Accumulating tiny charges after a large balance discards each increment. Group like scales before adding. Streaming data may need compensated accumulation instead.
balance = 2^54;
running = balance;
for k = 1:32
    running = running+1;
end
grouped = balance+sum(ones(1,32));
result = [running-balance grouped-balance];
assert(isequal(result,[0 32]), ...
    'sum_order:check', 'The grouped total preserves all 32 units while the running balance loses them.');
end
