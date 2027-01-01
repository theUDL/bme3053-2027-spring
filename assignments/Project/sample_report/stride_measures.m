function G = stride_measures(G, cond)
%STRIDE_MEASURES Step 4: stride length (trapezoid rule of the velocity between heel strikes) and stride time.
%   Adds G.(c).L (m) and G.(c).T (s), one value per stride.
for c = cond
    k = G.(c).strike;  t = G.(c).t;  v = G.(c).v;
    n = numel(k) - 1;
    L = zeros(n, 1);  T = zeros(n, 1);
    for i = 1:n
        j = k(i):k(i+1);
        L(i) = trapz(t(j), v(j));
        T(i) = t(k(i+1)) - t(k(i));
    end
    G.(c).L = L;  G.(c).T = T;
end
end
