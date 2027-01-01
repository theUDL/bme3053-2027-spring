%% SAMPLE final project: interpolation experiment (A. Student)
% A copy of sample_gait_main.m (steps 1-5, no figure) with one experiment in Step 2: the team's method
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

%% Step 2 experiment: pchip (team) vs linear interpolation
% Iterations: keep every k-th raw velocity sample (k = 2, 4, 8, 16); reference: the samples left out.
ks = [2 4 8 16];
rmsE = zeros(2, numel(ks));
for i = 1:numel(ks)                           % loop 1: RMS error
    e = zeros(2, 2);                          % rows: pchip, linear; columns: conditions
    for j = 1:2
        tr = raw.(cond(j)).t;  vr = raw.(cond(j)).v;
        keep = false(size(tr));  keep(1:ks(i):end) = true;  keep(end) = true;
        out = ~keep;
        e(1, j) = rms_error(interp1(tr(keep), vr(keep), tr(out), 'pchip'), vr(out));
        e(2, j) = rms_error(interp1(tr(keep), vr(keep), tr(out), 'linear'), vr(out));
    end
    rmsE(:, i) = sqrt(mean(e.^2, 2));         % pooled over the two paces
end
tm = zeros(2, numel(ks));
for i = 1:numel(ks)                           % loop 2: computing time
    tr = raw.normal.t;  vr = raw.normal.v;
    keep = false(size(tr));  keep(1:ks(i):end) = true;  keep(end) = true;
    tm(1, i) = time_per_call(@() interp1(tr(keep), vr(keep), tr, 'pchip'));
    tm(2, i) = time_per_call(@() interp1(tr(keep), vr(keep), tr, 'linear'));
end
fprintf('\nHold-out RMS error of the foot velocity (m/s), pchip | linear\n');
for i = 1:numel(ks)
    fprintf('keep every %2d: %.4f | %.4f   time %.1f | %.1f us\n', ks(i), rmsE(:, i), 1e6*tm(:, i));
end
GA = stride_measures(find_strikes(to_grid(data, cond, dt, 'linear'), cond, dt), cond);   % does the answer change?
for c = cond
    fprintf('%-6s linear: %d strides, length %.3f m (pchip %.3f), time %.3f s (pchip %.3f)\n', c, ...
        numel(GA.(c).L), mean(GA.(c).L), mean(G.(c).L), mean(GA.(c).T), mean(G.(c).T));
end

%% Figure: RMS error and computing time against the iterations
fig = figure('Theme', 'light', 'Position', [100 100 1000 380]);
subplot(1, 2, 1)
loglog(ks, rmsE(1, :), 'o-', ks, rmsE(2, :), 's-', 'LineWidth', 1.6); grid on
xlabel('keep every k-th sample'); ylabel('hold-out RMS error (m/s)'); title('A. Student: interpolation: RMS error'); legend({'pchip', 'linear'}, 'Location', 'best'); set(gca, 'FontSize', 12)
subplot(1, 2, 2)
loglog(ks, 1e6*tm(1, :), 'o-', ks, 1e6*tm(2, :), 's-', 'LineWidth', 1.6); grid on
xlabel('keep every k-th sample'); ylabel('time per call (\mus)'); title('A. Student: interpolation: computing time'); legend({'pchip', 'linear'}, 'Location', 'best'); set(gca, 'FontSize', 12)
exportgraphics(fig, fullfile(here, 'sample_member_A.png'), 'Resolution', 170);
