function result = rejected_step()
% Retry from the last accepted state after a failed step.
% Committing a failed trial moves the initial condition. Preserve the prior state through rejection. General controllers must cap retries.
y = 1;
t = 0;
accepted = 0;
for h = [1 0.5 0.5]
    trial = y-h*y;
    estimate = h^2*abs(y)/2;
    if estimate > 0.2
        continue
    end
    y = trial;
    t = t+h;
    accepted = accepted+1;
end
result = [t y accepted];
assert(isequal(result,[1 0.25 2]), ...
    'rejected_step:check', 'A rejected unit step leaves two accepted half steps and final state one quarter.');
end
