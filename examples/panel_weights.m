function result = panel_weights()
% Check alternating quadrature weights on a cubic.
% Equal interior weights bias curved profiles. Composite Simpson needs an even panel count and uniform spacing. Use measured trapezoids for irregular data.
x = linspace(0,2,7);
y = 10+x.^3;
area = (x(2)-x(1))/3*(y(1)+4*sum(y(2:2:end-1))+2*sum(y(3:2:end-2))+y(end));
result = [area trapz(x,y)];
assert(abs(area-24) < 1e-12 && trapz(x,y) > 24.1, ...
    'panel_weights:check', 'The weighted sum gives 24 within 1e-12 and trapezoids overshoot.');
end
