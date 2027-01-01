function I = integ_trapezoid(x, y)
%INTEG_TRAPEZOID Composite trapezoidal rule (Lecture 12.2).
%   I = integ_trapezoid(x, y)
%   I = sum (x(i+1) - x(i)) * (y(i) + y(i+1)) / 2. Uneven steps are fine.
%   x : increasing sample points; y : values (same length, no NaN); I in units of y times units of x.
%   Error shrinks like h^2 when the step h is halved (about 4 times smaller).
x = x(:); y = y(:);
if numel(x) ~= numel(y), error('integ_trapezoid: x and y must have the same length.'); end
if numel(x) < 2, error('integ_trapezoid: need at least 2 points.'); end
if any(isnan(x)) || any(isnan(y)), error('integ_trapezoid: fill or remove NaN values first.'); end
if any(diff(x) <= 0), error('integ_trapezoid: x must be strictly increasing.'); end
I = sum(diff(x) .* (y(1:end-1) + y(2:end)) / 2);
end
