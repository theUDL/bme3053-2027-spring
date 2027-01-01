%% SAMPLE final project: differentiation experiment (C. Student)
% A copy of sample_gait_main.m (steps 1-5, no figure) with one experiment in Step 3: the team's method
% against an alternative, one loop for the RMS error over the iterations, one loop for the computing time,
% and a 2-panel figure. Paths are relative to this file.

clear; close all; clc;
here = fileparts(mfilename('fullpath'));
cond = ["normal", "fast"];
dt = 0.01;

%% Steps 1-5 of the team pipeline (as in sample_gait_main.m)
data = load_gait(fullfile(here, 'sample_gait.csv'), cond, false);
G = to_grid(data, cond, dt);
G = find_strikes(G, cond, dt);
G = stride_measures(G, cond);
compare_paces(G, cond);
raw = struct();                               % the raw (uneven) samples, for the experiment
for c = cond
    r = data(data.condition == c, :);
    raw.(c).t = r.time_s;  raw.(c).v = r.foot_velocity_m_s;
end

%% Step 3 experiment: central (team) vs forward differences for dv/dt
% The smoothed velocity (pchip onto 0.001 s, 0.05 s moving average) is sampled every h;
% iterations: h = 0.04 ... 0.005 s; reference: the central difference at h = 0.001 s at the same times.
hs = [0.04 0.02 0.01 0.005];
fine = struct();
for c = cond
    tf = (ceil(raw.(c).t(1) / 0.001) * 0.001 : 0.001 : floor(raw.(c).t(end) / 0.001) * 0.001)';
    fine.(c).t = tf;
    fine.(c).v = movmean(interp1(raw.(c).t, raw.(c).v, tf, 'pchip'), 51);
    fine.(c).dv = deriv_central(tf, fine.(c).v);
end
rmsE = zeros(2, numel(hs));
for i = 1:numel(hs)                           % loop 1: RMS error
    m = round(hs(i) / 0.001);  e = zeros(2, 2);
    for j = 1:2
        f = fine.(cond(j));  idx = (1:m:numel(f.t))';
        th = f.t(idx);  vh = f.v(idx);  ref = f.dv(idx);  in = 2:numel(idx) - 1;    % interior points
        dc = deriv_central(th, vh);  dfw = deriv_forward(th, vh);
        e(1, j) = rms_error(dc(in), ref(in));
        e(2, j) = rms_error(dfw(in), ref(in));
    end
    rmsE(:, i) = sqrt(mean(e.^2, 2));
end
tm = zeros(2, numel(hs));
for i = 1:numel(hs)                           % loop 2: computing time
    f = fine.normal;  idx = (1:round(hs(i) / 0.001):numel(f.t))';  th = f.t(idx);  vh = f.v(idx);
    tm(1, i) = time_per_call(@() deriv_central(th, vh));
    tm(2, i) = time_per_call(@() deriv_forward(th, vh));
end
fprintf('\nRMS error of dv/dt (m/s^2) against the central difference at h = 0.001 s, central | forward\n');
for i = 1:numel(hs)
    fprintf('h %.3f s: %.4f | %.4f   time %.2f | %.2f us\n', hs(i), rmsE(:, i), 1e6*tm(:, i));
end
for c = cond                                  % does the answer change?
    dvf = deriv_forward(G.(c).t, movmean(G.(c).v, 5));
    kf = find(islocalmin(dvf, 'MinSeparation', 0.5, 'SamplePoints', G.(c).t) & dvf < 0.5 * min(dvf));
    if numel(kf) == numel(G.(c).strike)
        fprintf('%-6s forward: %d heel strikes (central %d), on average %.1f ms earlier\n', c, numel(kf), ...
            numel(G.(c).strike), -1e3*mean(G.(c).t(kf) - G.(c).t(G.(c).strike)));
    else
        fprintf('%-6s forward: %d heel strikes (central %d)\n', c, numel(kf), numel(G.(c).strike));
    end
end

%% Figure: RMS error and computing time against the iterations
fig = figure('Theme', 'light', 'Position', [100 100 1000 380]);
subplot(1, 2, 1)
loglog(hs, rmsE(1, :), 'o-', hs, rmsE(2, :), 's-', 'LineWidth', 1.6); grid on
xlabel('step h (s)'); ylabel('RMS error of dv/dt (m/s^2)'); title('C. Student: differentiation: RMS error'); legend({'central', 'forward'}, 'Location', 'best'); set(gca, 'FontSize', 12)
subplot(1, 2, 2)
loglog(hs, 1e6*tm(1, :), 'o-', hs, 1e6*tm(2, :), 's-', 'LineWidth', 1.6); grid on
xlabel('step h (s)'); ylabel('time per call (\mus)'); title('C. Student: differentiation: computing time'); legend({'central', 'forward'}, 'Location', 'best'); set(gca, 'FontSize', 12)
exportgraphics(fig, fullfile(here, 'sample_member_C.png'), 'Resolution', 170);
