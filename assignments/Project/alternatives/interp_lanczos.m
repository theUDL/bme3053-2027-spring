function yq = interp_lanczos(x, y, xq, a)
%INTERP_LANCZOS Lanczos interpolation of evenly spaced samples (Lecture 12.2).
%   yq = interp_lanczos(x, y, xq, a)
%   f(xq) = sum_i y_i * L((xq - x_i)/h),  L(u) = sinc(u)*sinc(u/a) for |u| < a, 0 outside,
%   sinc(u) = sin(pi*u)/(pi*u). Uses the 2a nearest samples; a = 2 or 3 is usual.
%   x, y : samples, x evenly spaced (step h) and increasing; xq: query points; a: whole number >= 1
%   Near the ends fewer than 2a neighbors exist, so the result there is less accurate.
x = x(:); y = y(:);
if nargin < 4, a = 3; end
if numel(x) ~= numel(y), error('interp_lanczos: x and y must have the same length.'); end
if any(isnan(x)) || any(isnan(y)), error('interp_lanczos: remove or fill the NaN samples first.'); end
h = diff(x);
if any(h <= 0) || max(abs(h - h(1))) > 1e-6 * abs(h(1))
    error('interp_lanczos: x must be evenly spaced and increasing (interpolate onto an even grid first).');
end
if a < 1 || a ~= round(a), error('interp_lanczos: a must be a whole number >= 1.'); end
h = h(1);
yq = zeros(size(xq));
for q = 1:numel(xq)
    u = (xq(q) - x) / h;
    w = zeros(size(u));
    in = abs(u) < a;
    uu = u(in);
    s1 = ones(size(uu)); s2 = ones(size(uu));
    nz = uu ~= 0;
    s1(nz) = sin(pi*uu(nz)) ./ (pi*uu(nz));
    s2(nz) = sin(pi*uu(nz)/a) ./ (pi*uu(nz)/a);
    w(in) = s1 .* s2;
    yq(q) = sum(w .* y);
end
end
