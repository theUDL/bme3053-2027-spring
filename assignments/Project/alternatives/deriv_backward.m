function d = deriv_backward(t, y)
%DERIV_BACKWARD Backward divided difference (Lecture 13.1).
%   d = deriv_backward(t, y)  d(i) = (y(i) - y(i-1)) / (t(i) - t(i-1)); the first point uses a forward difference.
%   t : increasing times (uneven steps allowed); y : values; d in units of y per unit of t.
%   Error is proportional to the step h.
t = t(:); y = y(:);
if numel(t) ~= numel(y), error('deriv_backward: t and y must have the same length.'); end
if numel(t) < 2, error('deriv_backward: need at least 2 points.'); end
if any(isnan(t)) || any(isnan(y)), error('deriv_backward: fill or remove NaN values first.'); end
if any(diff(t) <= 0), error('deriv_backward: t must be strictly increasing.'); end
d = zeros(size(y));
d(2:end) = diff(y) ./ diff(t);
d(1) = (y(2) - y(1)) / (t(2) - t(1));
end
