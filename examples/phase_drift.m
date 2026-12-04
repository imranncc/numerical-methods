function result = phase_drift()
% Check oscillator phase even when energy is conserved.
% Unit modulus alone cannot certify timing. Track unwrapped phase as well as energy. Event times are an alternative when phase is unavailable.
h = 0.5;
n = 200;
factor = (1+1i*h/2)/(1-1i*h/2);
lag = n*(h-angle(factor));
result = [abs(factor)^n lag];
assert(abs(result(1)-1) < 1e-12 && lag > 1, ...
    'phase_drift:check', 'The midpoint factor has unit modulus but accumulates over one radian of lag.');
end
