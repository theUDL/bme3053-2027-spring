function [C0, k] = fit_exp_loglinear(t, c)
%FIT_EXP_LOGLINEAR Fit C = C0*exp(-k*t) by a straight line through log C (Lecture 14.2).
%   [C0, k] = fit_exp_loglinear(t, c)
%   polyfit(t, log(c), 1) gives log C = log C0 - k t. One step, no iterations.
%   t : times; c : positive values (NaN are skipped); C0 in units of c, k in 1/(unit of t).
%   Assumes c > 0. Taking the log gives small values more weight than the nonlinear fit does.
t = t(:); c = c(:);
if numel(t) ~= numel(c), error('fit_exp_loglinear: t and c must have the same length.'); end
ok = ~isnan(t) & ~isnan(c);
if any(c(ok) <= 0), error('fit_exp_loglinear: every value must be positive to take its log.'); end
if nnz(ok) < 2, error('fit_exp_loglinear: need at least 2 valid points.'); end
p = polyfit(t(ok), log(c(ok)), 1);
k = -p(1);
C0 = exp(p(2));
end
