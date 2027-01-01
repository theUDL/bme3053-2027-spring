function d = deriv_central(t, y)
%DERIV_CENTRAL Central divided difference (Lecture 13.1).
%   d = deriv_central(t, y)   d(i) = (y(i+1) - y(i-1)) / (t(i+1) - t(i-1)) inside; one-sided at the two ends.
%   t : increasing times (uneven steps allowed); y : values; d in units of y per unit of t.
%   Error is proportional to h^2 inside (halve h, error about 4 times smaller); the end points are first order.
t = t(:); y = y(:);
if numel(t) ~= numel(y), error('deriv_central: t and y must have the same length.'); end
if numel(t) < 3, error('deriv_central: need at least 3 points.'); end
if any(isnan(t)) || any(isnan(y)), error('deriv_central: fill or remove NaN values first.'); end
if any(diff(t) <= 0), error('deriv_central: t must be strictly increasing.'); end
d = zeros(size(y));
d(2:end-1) = (y(3:end) - y(1:end-2)) ./ (t(3:end) - t(1:end-2));
d(1) = (y(2) - y(1)) / (t(2) - t(1));
d(end) = (y(end) - y(end-1)) / (t(end) - t(end-1));
end
