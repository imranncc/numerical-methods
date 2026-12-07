function result = volume_check()
% Validate fitted flow on withheld samples and total volume.
% Exact interpolation follows sensor noise. Withhold clean checkpoints and compare litres as well as rates. Change the linear model when residuals show curvature.
t = 0:4;
rate = 8+t+[1 -2 2 -2 1];
holdout = 0.5:1:3.5;
q = 0:0.125:4;
for k = 1:2
    degrees = [1 4];
    p = polyfit(t,rate,degrees(k));
    training(k) = norm(polyval(p,t)-rate);
    unseen(k) = norm(polyval(p,holdout)-(8+holdout));
    litres(k) = trapz(q,polyval(p,q));
end
result = [training unseen litres];
assert(training(2) < 1e-10 && training(1) > 1 && unseen(1) < 1e-10 && unseen(2) > 1 && abs(litres(1)-40) < 1e-10 && abs(litres(2)-40) > 1, ...
    'volume_check:check', 'A line beats a quartic on withheld rates and recovers 40 litres within 1e-10 while the quartic misses by over one litre.');
end
