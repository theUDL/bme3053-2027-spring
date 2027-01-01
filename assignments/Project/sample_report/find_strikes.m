function G = find_strikes(G, cond, dt)
%FIND_STRIKES Step 3: heel strikes from the derivative of the foot velocity.
%   Smooth the velocity (5-sample moving average), central differences (gradient); a heel strike is a local
%   minimum of dv/dt that is deeper than half the deepest minimum and at least 0.5 s after the previous one.
%   Adds G.(c).dv (m/s^2) and G.(c).strike (indices into G.(c).t).
for c = cond
    dv = gradient(movmean(G.(c).v, 5), dt);
    G.(c).dv = dv;
    G.(c).strike = find(islocalmin(dv, 'MinSeparation', 0.5, 'SamplePoints', G.(c).t) & dv < 0.5 * min(dv));
end
end
