function [p, rms_history] = fit_exp_nonlinear(t, c, p0)
%FIT_EXP_NONLINEAR Fit C = C0*exp(-k*t) by least squares with fminsearch (Lecture 14.2).
%   [p, rms_history] = fit_exp_nonlinear(t, c, p0)
%   Minimizes the sum of squared errors between the model and c over p = [C0 k].
%   t, c : data (NaN pairs skipped); p0 : starting guess [C0 k] (for example from fit_exp_loglinear)
%   p    : [C0 k]; rms_history : RMS residual (units of c) after every fminsearch iteration,
%          for an "RMS error vs iterations" plot.
t = t(:); c = c(:);
if numel(t) ~= numel(c), error('fit_exp_nonlinear: t and c must have the same length.'); end
if numel(p0) ~= 2, error('fit_exp_nonlinear: p0 must be [C0 k].'); end
ok = ~isnan(t) & ~isnan(c);
t = t(ok); c = c(ok);
if numel(t) < 2, error('fit_exp_nonlinear: need at least 2 valid points.'); end
model = @(q) q(1) * exp(-q(2) * t);
sse = @(q) sum((model(q) - c).^2);
rms_history = [];
opts = optimset('OutputFcn', @record, 'TolX', 1e-10, 'TolFun', 1e-12, 'MaxIter', 2000, 'MaxFunEvals', 4000);
p = fminsearch(sse, p0(:)', opts);
    function stop = record(q, ~, state)
        stop = false;
        if strcmp(state, 'iter')
            rms_history(end + 1) = sqrt(mean((model(q) - c).^2)); %#ok<AGROW>
        end
    end
end
