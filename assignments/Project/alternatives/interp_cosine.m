function yq = interp_cosine(x, y, xq)
%INTERP_COSINE Cosine interpolation between neighboring samples (Lecture 12.2).
%   yq = interp_cosine(x, y, xq)
%   Between x(i) and x(i+1): mu = (xq - x(i))/(x(i+1) - x(i)), mu2 = (1 - cos(pi*mu))/2,
%   yq = y(i) + (y(i+1) - y(i))*mu2. Flat (slope 0) at every sample: good when samples sit at peaks and troughs.
%   x, y : samples (x strictly increasing, any spacing); xq inside [min(x), max(x)]; yq in the units of y.
x = x(:); y = y(:);
if numel(x) ~= numel(y), error('interp_cosine: x and y must have the same length.'); end
if numel(x) < 2, error('interp_cosine: need at least 2 samples.'); end
if any(isnan(x)) || any(isnan(y)), error('interp_cosine: remove the NaN samples first.'); end
if any(diff(x) <= 0), error('interp_cosine: x must be strictly increasing.'); end
if any(xq < x(1) | xq > x(end)), error('interp_cosine: query points must lie inside the data range.'); end
xc = xq(:);
i = discretize(xc, x);                        % interval of each query point
i(isnan(i)) = numel(x) - 1;                   % xq == x(end)
mu = (xc - x(i)) ./ (x(i+1) - x(i));
mu2 = (1 - cos(pi*mu)) / 2;
yq = reshape(y(i) + (y(i+1) - y(i)) .* mu2, size(xq));
end
