function I = integ_simpson13(x, y)
%INTEG_SIMPSON13 Composite Simpson's 1/3 rule (Lecture 12.2).
%   I = integ_simpson13(x, y)
%   I = h/3 * [y0 + 4(y1 + y3 + ...) + 2(y2 + y4 + ...) + yn].
%   x : EQUALLY spaced points with an EVEN number of segments (odd number of points); y : values, no NaN.
%   Exact for cubics; error shrinks like h^4 (about 16 times smaller when h is halved).
x = x(:); y = y(:);
if numel(x) ~= numel(y), error('integ_simpson13: x and y must have the same length.'); end
n = numel(x) - 1;
if n < 2 || mod(n, 2) ~= 0
    error('integ_simpson13: needs an even number of segments (an odd number of points); got %d segments.', n);
end
if any(isnan(x)) || any(isnan(y)), error('integ_simpson13: fill or remove NaN values first.'); end
h = diff(x);
if any(h <= 0) || max(abs(h - h(1))) > 1e-6 * abs(h(1))
    error('integ_simpson13: the points must be equally spaced (interpolate onto an even grid first).');
end
h = h(1);
I = h/3 * (y(1) + 4*sum(y(2:2:end-1)) + 2*sum(y(3:2:end-2)) + y(end));
end
