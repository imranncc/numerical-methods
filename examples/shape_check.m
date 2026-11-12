function result = shape_check()
% Detect negative spline predictions between positive readings.
% Smooth splines may overshoot. Use shape preserving interpolation to keep a floor at the cost of second derivative continuity. Reconsider for oscillatory processes.
t = 0:3;
y = [5 0.1 0.1 5];
q = 0:0.01:3;
smooth = spline(t,y,q);
bounded = pchip(t,y,q);
result = [min(smooth) min(bounded)];
assert(max(abs(smooth(1:100:end)-y)) < 1e-12 && max(abs(bounded(1:100:end)-y)) < 1e-12 && min(smooth) < 0 && min(bounded) > 0, ...
    'shape_check:check', 'Both reproduce knots but the spline dips below zero while the shape preserving curve stays positive.');
end
