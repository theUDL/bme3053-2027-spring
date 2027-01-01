function [m, ci95, history] = bootstrap_mean(x, n_boot)
%BOOTSTRAP_MEAN Mean and 95 % confidence interval by bootstrap resampling (Lecture 14.2).
%   [m, ci95, history] = bootstrap_mean(x, n_boot)
%   Draws n_boot resamples of x with replacement and takes the mean of each.
%   x : samples (NaN are skipped); n_boot : number of resamples (for example 2000)
%   m : mean of x; ci95 : [low high] 2.5th and 97.5th percentiles of the resampled means (sorted ranks)
%   history : running estimate of the mean after each resample (for an "error vs iterations" plot).
%   The alternative is the t-based interval mean +- t*s/sqrt(n). Set rng first to make it repeatable.
x = x(:); x = x(~isnan(x));
if numel(x) < 2, error('bootstrap_mean: need at least 2 valid samples.'); end
if n_boot < 1 || n_boot ~= round(n_boot), error('bootstrap_mean: n_boot must be a whole number >= 1.'); end
n = numel(x);
means = mean(x(randi(n, n, n_boot)), 1);
m = mean(x);
s = sort(means);
lo = max(1, round(0.025 * n_boot)); hi = min(n_boot, round(0.975 * n_boot));
ci95 = [s(lo) s(hi)];
history = cumsum(means) ./ (1:n_boot);
end
