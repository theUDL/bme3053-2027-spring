%% Experiment: <member name>: <step>: <method A> vs <method B>
% Phase 2. Save a copy of this file as experiment_<step>.m (for example experiment_integration.m).
% It runs the same pipeline as project_main.m, but in YOUR step it runs two methods and measures them:
% one loop for the RMS error over the iterations, one loop for the computing time, then one figure.
% Put any alternative-method functions you use (from assignments/Project/alternatives/) in this folder.

clear; close all; clc;
here = fileparts(mfilename('fullpath'));
file = 'project1_drug_levels.csv';                  % your topic's file
if ~isfile(fullfile(here, file)), here = fileparts(which(file)); end

%% The steps before yours (the same calls as project_main.m)
data = step1_load(fullfile(here, file));
grid = step2_interpolate(data);

%% Your step: method A vs method B
% Iterations:        (what you refine: segments n, step h, point spacing, fitting iterations, resamples)
% Reference:         (the most refined result, an exact value, or samples you left out)
iters = [2 4 8 16 32 64];                           % for example the number of segments
rms_A = zeros(size(iters));  rms_B = zeros(size(iters));
time_A = zeros(size(iters)); time_B = zeros(size(iters));

% Loop 1: RMS error over the iterations
for i = 1:numel(iters)
    % yA = ...method A at iters(i)...;   yB = ...method B at iters(i)...;   ref = ...;
    % rms_A(i) = sqrt(mean((yA - ref).^2));   rms_B(i) = sqrt(mean((yB - ref).^2));
end

% Loop 2: computing time over the iterations (timeit; repeat a very fast call inside the handle)
for i = 1:numel(iters)
    % time_A(i) = timeit(@() ...method A at iters(i)...) * 1000;      % ms
    % time_B(i) = timeit(@() ...method B at iters(i)...) * 1000;
end

%% How much does the answer change? (run the steps after yours with method A and with method B)


%% Figure: RMS error and time against the iterations
figure
subplot(1, 2, 1); loglog(iters, rms_A, 'o-', iters, rms_B, 's-'); grid on
xlabel('iterations'); ylabel('RMS error'); legend('method A', 'method B')
subplot(1, 2, 2); loglog(iters, time_A, 'o-', iters, time_B, 's-'); grid on
xlabel('iterations'); ylabel('time (ms)'); legend('method A', 'method B')
