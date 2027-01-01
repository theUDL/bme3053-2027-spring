function G = to_grid(data, cond, dt, method)
%TO_GRID Step 2: interpolate the foot velocity and the ankle height onto an even time grid.
%   G = to_grid(data, cond, dt)            pchip (the team's method)
%   G = to_grid(data, cond, dt, method)    any interp1 method, e.g. 'linear'
%   G.(c).t, G.(c).v, G.(c).h: grid (s), velocity (m/s), height (m) for each condition c
if nargin < 4, method = 'pchip'; end
G = struct();
for c = cond
    r = data(data.condition == c, :);
    tg = (ceil(r.time_s(1) / dt) * dt : dt : floor(r.time_s(end) / dt) * dt)';
    ok = ~isnan(r.ankle_height_m);                  % the height has marker dropouts
    G.(c).t = tg;
    G.(c).v = interp1(r.time_s, r.foot_velocity_m_s, tg, method);
    G.(c).h = interp1(r.time_s(ok), r.ankle_height_m(ok), tg, method);
end
end
