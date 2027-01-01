function d = deriv_forward(t, y)
%DERIV_FORWARD Forward divided difference (Lecture 13.1).
%   d = deriv_forward(t, y)   d(i) = (y(i+1) - y(i)) / (t(i+1) - t(i)); the last point uses a backward difference.
%   t : increasing times (uneven steps allowed); y : values; d in units of y per unit of t.
%   Error is proportional to the step h (halve h, halve the error).
[t, y] = check_ty(t, y, 'deriv_forward');
d = zeros(size(y));
d(1:end-1) = diff(y) ./ diff(t);
d(end) = (y(end) - y(end-1)) / (t(end) - t(end-1));
end

function [t, y] = check_ty(t, y, name)
t = t(:); y = y(:);
if numel(t) ~= numel(y), error('%s: t and y must have the same length.', name); end
if numel(t) < 2, error('%s: need at least 2 points.', name); end
if any(isnan(t)) || any(isnan(y)), error('%s: fill or remove NaN values first.', name); end
if any(diff(t) <= 0), error('%s: t must be strictly increasing.', name); end
end
