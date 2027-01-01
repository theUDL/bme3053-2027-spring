function yq = interp_newton_dd(x, y, xq, order)
%INTERP_NEWTON_DD Newton divided-difference interpolation (Lecture 12.2).
%   yq = interp_newton_dd(x, y, xq, order)
%   x, y  : samples (x increasing, any spacing; same units as xq)
%   xq    : query points (inside [min(x), max(x)])
%   order : polynomial order n (1 = linear, 2 = quadratic, 3 = cubic); for each query point the polynomial
%           goes through the n+1 samples nearest to it
%   yq    : interpolated values (units of y)
%   Assumes: x strictly increasing, no NaN in x or y (remove missing samples first), numel(x) > order.
x = x(:); y = y(:);
if numel(x) ~= numel(y), error('interp_newton_dd: x and y must have the same length.'); end
if any(isnan(x)) || any(isnan(y)), error('interp_newton_dd: remove the NaN samples first.'); end
if any(diff(x) <= 0), error('interp_newton_dd: x must be strictly increasing.'); end
if order < 1 || order ~= round(order) || numel(x) <= order
    error('interp_newton_dd: order must be a whole number from 1 to numel(x)-1.');
end
if any(xq < x(1) | xq > x(end)), error('interp_newton_dd: query points must lie inside the data range.'); end
yq = zeros(size(xq));
for q = 1:numel(xq)
    [~, idx] = sort(abs(x - xq(q)));          % the order+1 nearest samples
    k = sort(idx(1:order+1));
    xs = x(k); b = y(k);
    for j = 2:order+1                         % divided-difference table, in place
        for i = order+1:-1:j
            b(i) = (b(i) - b(i-1)) / (xs(i) - xs(i-j+1));
        end
    end
    v = b(end);                               % nested (Horner) evaluation
    for i = order:-1:1
        v = b(i) + (xq(q) - xs(i)) * v;
    end
    yq(q) = v;
end
end
