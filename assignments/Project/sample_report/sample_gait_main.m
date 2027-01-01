%% SAMPLE final project: walking speed and stride length (gait) - main script
% The code of the SAMPLE report (sample_report.pdf). Gait is not one of the five project topics.
% Phase 1 (the team): this script calls one function file per step, in order, then makes the figure.
%   load_gait -> to_grid -> find_strikes -> stride_measures -> compare_paces -> plots
% Phase 2 (each member): experiment_interpolation.m, experiment_integration.m, experiment_differentiation.m.
% Everything needed is in this folder; paths are relative to this file, so the zip runs anywhere.

clear; close all; clc;
here = fileparts(mfilename('fullpath'));
cond = ["normal", "fast"];
dt = 0.01;                                    % grid step (s), 100 Hz

%% Step 1: Load the data
% Method: readtable (mixed text and numbers, with column names)
% Check:  number of rows per condition and number of missing heights
data = load_gait(fullfile(here, 'sample_gait.csv'), cond);

%% Step 2: Interpolate
% Method: pchip onto an even 100 Hz grid (both signals)
% Check:  compare pchip with linear in the marker gaps
G = to_grid(data, cond, dt);
GL = to_grid(data, cond, dt, 'linear');
for c = cond
    fprintf('%-6s check: largest pchip - linear difference of the height %.4f m\n', c, max(abs(G.(c).h - GL.(c).h)));
end

%% Step 3: Differentiate
% Method: smooth (5 samples), central differences (gradient); heel strike = minimum of dv/dt
% Check:  number of strides x mean stride time should be about the 30 s recorded
G = find_strikes(G, cond, dt);

%% Step 4: Integrate
% Method: trapezoid rule of the velocity from one heel strike to the next = stride length
G = stride_measures(G, cond);
for c = cond
    fprintf('%-6s %d strides, %d x %.2f s = %.1f s\n', c, numel(G.(c).L), numel(G.(c).L), mean(G.(c).T), sum(G.(c).T));
end

%% Step 5: Statistics
% Method: mean and SD per condition, Welch's two-sample t-test
[pL, pT] = compare_paces(G, cond);

%% Step 6: Plot the results
fig = figure('Theme', 'light', 'Position', [100 100 900 700]);
c = "normal";  w = G.(c).t < 5;
subplot(3, 1, 1)
plot(G.(c).t(w), G.(c).h(w), 'LineWidth', 1.5); hold on
ks = G.(c).strike(G.(c).t(G.(c).strike) < 5);
plot(G.(c).t(ks), G.(c).h(ks), 'v', 'MarkerFaceColor', 'k', 'MarkerEdgeColor', 'k')
ylabel('Ankle height (m)'); title('Normal pace: heel strikes found from dv/dt'); set(gca, 'FontSize', 14)
subplot(3, 1, 2)
plot(G.(c).t(w), G.(c).v(w), 'LineWidth', 1.5)
xlabel('Time (s)'); ylabel('Foot velocity (m/s)'); set(gca, 'FontSize', 14)
subplot(3, 1, 3)
boxchart([ones(size(G.normal.L)); 2*ones(size(G.fast.L))], [G.normal.L; G.fast.L]);
set(gca, 'XTick', [1 2], 'XTickLabel', {'normal', 'fast'}, 'FontSize', 14); ylabel('Stride length (m)')
print(fig, fullfile(here, 'sample_figure'), '-dpng', '-r200');

%% Answer to the question
% Walking faster, this subject took longer strides (about 1.30 -> 1.64 m) AND quicker ones (about 1.11 -> 0.90 s);
% both differences are far larger than the stride-to-stride variation (p << 0.001).
