%% demo_alternatives.m - comparing two methods: RMS error and computing time vs iterations
% The model for the Results section of your final-project report. For each of the four steps it compares two
% methods on a function whose answer is KNOWN, and plots
%   (1) the RMS error against the number of "iterations" (more points, smaller steps, more fminsearch iterations)
%   (2) the computing time (timeit, median of several runs) against the same iterations.
% With your own data the answer is usually not known: compare with your most refined result instead, or, for
% interpolation, leave some samples out and predict them (see README.md).
% Run it from this folder, or after activate. Figures are saved next to this file.

clear; close all;
here = fileparts(mfilename('fullpath'));
addpath(here);
med_time = @(f) time_per_call(f, 1000);                  % s per call: median of 5 timeit calls, each running f 1000 times

%% 1. Interpolation: linear (interp1) vs Newton divided differences (cubic), drug curve, held-out midpoints
C = @(t) 10*(exp(-0.2*t) - exp(-1.2*t));                 % mg/L, the Lecture 12.2 model
h_list = [2 1 0.5 0.25 0.125];                          % sample spacing (h): halve it each "iteration"
[e_lin, e_ndd, t_lin, t_ndd] = deal(zeros(size(h_list)));
for j = 1:numel(h_list)
    x = 0:h_list(j):12;  y = C(x);
    xq = x(1:end-1) + h_list(j)/2;                      % held-out points halfway between samples
    e_lin(j) = rms_error(interp1(x, y, xq, 'linear'), C(xq));
    e_ndd(j) = rms_error(interp_newton_dd(x, y, xq, 3), C(xq));
    t_lin(j) = med_time(@() interp1(x, y, xq, 'linear'));
    t_ndd(j) = med_time(@() interp_newton_dd(x, y, xq, 3));
end
n_pts = 12 ./ h_list + 1;
show(n_pts, e_lin, e_ndd, t_lin, t_ndd, 'number of samples', 'RMS error (mg/L)', ...
     {'linear (interp1)', 'Newton divided differences, cubic'}, 'Interpolation', fullfile(here, 'demo_interpolation.png'));
fprintf('Interpolation, %d -> %d samples: RMS linear %.3g -> %.3g, cubic NDD %.3g -> %.3g mg/L\n', ...
    n_pts(1), n_pts(end), e_lin(1), e_lin(end), e_ndd(1), e_ndd(end));

%% 2. Integration: trapezoid vs Simpson's 1/3, int_0.1^1.3 5x exp(-2x) dx
f = @(x) 5*x.*exp(-2*x);
F = @(x) -5/4*exp(-2*x).*(2*x + 1);                     % antiderivative
I_exact = F(1.3) - F(0.1);
n_list = 2.^(1:8);                                      % segments: double each "iteration"
[e_tr, e_si, t_tr, t_si] = deal(zeros(size(n_list)));
for j = 1:numel(n_list)
    x = linspace(0.1, 1.3, n_list(j) + 1);  y = f(x);
    e_tr(j) = rms_error(integ_trapezoid(x, y), I_exact);
    e_si(j) = rms_error(integ_simpson13(x, y), I_exact);
    t_tr(j) = med_time(@() integ_trapezoid(x, y));
    t_si(j) = med_time(@() integ_simpson13(x, y));
end
show(n_list, e_tr, e_si, t_tr, t_si, 'number of segments n', 'error', ...
     {'trapezoid', 'Simpson''s 1/3'}, 'Integration', fullfile(here, 'demo_integration.png'));
fprintf('Integration, exact %.6f: n = 2 -> 256, trapezoid %.3g -> %.3g, Simpson %.3g -> %.3g\n', ...
    I_exact, e_tr(1), e_tr(end), e_si(1), e_si(end));

%% 3. Differentiation: forward vs central differences of exp(-0.2 t) on [0, 10]
g = @(t) exp(-0.2*t);  dg = @(t) -0.2*exp(-0.2*t);
h_list = 2.^-(0:7);                                     % step: halve it each "iteration"
[e_fw, e_ce, t_fw, t_ce] = deal(zeros(size(h_list)));
for j = 1:numel(h_list)
    t = (0:h_list(j):10)';  y = g(t);
    in = 2:numel(t)-1;                                  % compare inside (the end points are one-sided in both)
    dfw = deriv_forward(t, y);  dce = deriv_central(t, y);
    e_fw(j) = rms_error(dfw(in), dg(t(in)));
    e_ce(j) = rms_error(dce(in), dg(t(in)));
    t_fw(j) = med_time(@() deriv_forward(t, y));
    t_ce(j) = med_time(@() deriv_central(t, y));
end
n_pts = 10 ./ h_list + 1;
show(n_pts, e_fw, e_ce, t_fw, t_ce, 'number of points (step halved each time)', 'RMS error (1/s)', ...
     {'forward', 'central'}, 'Differentiation', fullfile(here, 'demo_differentiation.png'));
fprintf('Differentiation, h = 1 -> %.4g: RMS forward %.3g -> %.3g, central %.3g -> %.3g\n', ...
    h_list(end), e_fw(1), e_fw(end), e_ce(1), e_ce(end));

%% 4. Statistics: log-linear fit vs nonlinear least squares (fminsearch), noisy exponential decay
rng(3);
t = (0:0.5:10)';  C0 = 8;  k = 0.35;
c = C0*exp(-k*t) + 0.15*randn(size(t));                 % mg/L, noise of 0.15 mg/L
c(c <= 0) = NaN;                                        % the log needs positive values
[C0_ll, k_ll] = fit_exp_loglinear(t, c);
rms_ll = rms_error(C0_ll*exp(-k_ll*t), c);
[p_nl, rms_hist] = fit_exp_nonlinear(t, c, [C0_ll k_ll]);
[~, rms_hist_bad] = fit_exp_nonlinear(t, c, [1 1]);     % from a poor start, to see the iterations work
t_ll = med_time(@() fit_exp_loglinear(t, c));
t_nl = med_time(@() fit_exp_nonlinear(t, c, [C0_ll k_ll]));
fig = figure('Position', [100 100 1000 420], 'Theme', 'light');
subplot(1, 2, 1)
semilogy(1:numel(rms_hist_bad), rms_hist_bad, 'o-', 'MarkerSize', 3); hold on
semilogy(1:numel(rms_hist), rms_hist, 's-', 'MarkerSize', 3);
yline(rms_ll, 'k--'); hold off; grid on
xlabel('fminsearch iteration'); ylabel('RMS residual (mg/L)'); title('Statistics: RMS error vs iterations')
legend('nonlinear, start [1 1]', 'nonlinear, start = log-linear fit', 'log-linear (one step)', 'Location', 'northeast')
subplot(1, 2, 2)
bar(categorical({'log-linear', 'nonlinear'}), 1e3*[t_ll t_nl]); grid on
ylabel('time (ms)'); title('Statistics: computing time')
exportgraphics(fig, fullfile(here, 'demo_statistics.png'), 'Resolution', 150);
fprintf('Statistics: true C0 = 8, k = 0.35; log-linear C0 = %.3f, k = %.4f (RMS %.4f); nonlinear C0 = %.3f, k = %.4f (RMS %.4f, %d iterations)\n', ...
    C0_ll, k_ll, rms_ll, p_nl(1), p_nl(2), rms_hist(end), numel(rms_hist));
fprintf('Times: log-linear %.3f ms, nonlinear %.3f ms\n', 1e3*t_ll, 1e3*t_nl);

%% Helper: two panels, RMS error and computing time against iterations (log axes)
function show(n, e1, e2, t1, t2, xl, yl, names, step, file)
fig = figure('Position', [100 100 1000 420], 'Theme', 'light');
subplot(1, 2, 1)
loglog(n, e1, 'o-', n, e2, 's-', 'LineWidth', 1.4); grid on
xlabel(xl); ylabel(yl); title([step ': RMS error vs iterations']); legend(names, 'Location', 'southwest')
subplot(1, 2, 2)
loglog(n, 1e3*t1, 'o-', n, 1e3*t2, 's-', 'LineWidth', 1.4); grid on
xlabel(xl); ylabel('time per call (ms)'); title([step ': computing time']); legend(names, 'Location', 'northwest')
exportgraphics(fig, file, 'Resolution', 150);
end

%% Helper: time one call of f. Fast functions take microseconds, too short for one timeit call to measure,
% so run f R times inside each timeit call and divide by R (median of 5 such calls).
function s = time_per_call(f, R)
f();                                                    % warm up (the first call is slower)
s = median(arrayfun(@(k) timeit(@() repeat(f, R)), 1:5)) / R;
end
function repeat(f, R)
for r = 1:R
    f();
end
end
