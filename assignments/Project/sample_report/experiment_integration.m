%% SAMPLE final project: integration experiment (B. Student)
% A copy of sample_gait_main.m (steps 1-5, no figure) with one experiment in Step 4: the team's method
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

%% Step 4 experiment: trapezoid (team) vs Simpson's 1/3 rule for the stride length
% Iterations: the grid step inside each stride, dt = 0.08 ... 0.005 s (an even number of segments);
% reference: Simpson's rule at dt = 0.001 s on the same strides.
dts = [0.08 0.04 0.02 0.01 0.005];
strides = [];  pace = strings(0, 1);          % [start end] times of every stride
for c = cond
    tk = G.(c).t(G.(c).strike);
    strides = [strides; tk(1:end-1) tk(2:end)];                    %#ok<AGROW>
    pace = [pace; repmat(c, numel(tk) - 1, 1)];                     %#ok<AGROW>
end
vfun = @(c, x) interp1(raw.(c).t, raw.(c).v, x, 'pchip');
nseg = @(a, b, d) 2 * max(1, round((b - a) / d / 2));              % an even number of segments
Lref = zeros(size(strides, 1), 1);
for s = 1:size(strides, 1)
    x = linspace(strides(s, 1), strides(s, 2), nseg(strides(s, 1), strides(s, 2), 0.001) + 1);
    Lref(s) = integ_simpson13(x, vfun(pace(s), x));
end
rmsE = zeros(2, numel(dts));  Lmean = zeros(2, numel(dts));
for i = 1:numel(dts)                          % loop 1: RMS error
    LT = zeros(size(Lref));  LS = LT;
    for s = 1:size(strides, 1)
        x = linspace(strides(s, 1), strides(s, 2), nseg(strides(s, 1), strides(s, 2), dts(i)) + 1);
        y = vfun(pace(s), x);
        LT(s) = integ_trapezoid(x, y);  LS(s) = integ_simpson13(x, y);
    end
    rmsE(:, i) = [rms_error(LT, Lref); rms_error(LS, Lref)];
    Lmean(:, i) = [mean(LT); mean(LS)];
end
tm = zeros(2, numel(dts));
for i = 1:numel(dts)                          % loop 2: computing time (one stride)
    x = linspace(strides(1, 1), strides(1, 2), nseg(strides(1, 1), strides(1, 2), dts(i)) + 1);
    y = vfun(pace(1), x);
    tm(1, i) = time_per_call(@() integ_trapezoid(x, y));
    tm(2, i) = time_per_call(@() integ_simpson13(x, y));
end
fprintf('\nRMS error of the stride length (m) against Simpson at dt = 0.001 s, trapezoid | Simpson\n');
for i = 1:numel(dts)
    fprintf('dt %.3f s: %.2e | %.2e   time per stride %.2f | %.2f us\n', dts(i), rmsE(:, i), 1e6*tm(:, i));
end
fprintf('at dt = 0.01 s, mean stride length over both paces: trapezoid %.4f m, Simpson %.4f m\n', Lmean(:, dts == 0.01));

%% Figure: RMS error and computing time against the iterations
fig = figure('Theme', 'light', 'Position', [100 100 1000 380]);
subplot(1, 2, 1)
loglog(dts, rmsE(1, :), 'o-', dts, rmsE(2, :), 's-', 'LineWidth', 1.6); grid on
xlabel('grid step dt (s)'); ylabel('RMS error of stride length (m)'); title('B. Student: integration: RMS error'); legend({'trapezoid', 'Simpson 1/3'}, 'Location', 'best'); set(gca, 'FontSize', 12)
subplot(1, 2, 2)
loglog(dts, 1e6*tm(1, :), 'o-', dts, 1e6*tm(2, :), 's-', 'LineWidth', 1.6); grid on
xlabel('grid step dt (s)'); ylabel('time per call (\mus)'); title('B. Student: integration: computing time'); legend({'trapezoid', 'Simpson 1/3'}, 'Location', 'best'); set(gca, 'FontSize', 12)
exportgraphics(fig, fullfile(here, 'sample_member_B.png'), 'Resolution', 170);
