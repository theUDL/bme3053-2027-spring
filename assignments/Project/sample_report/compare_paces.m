function [pL, pT] = compare_paces(G, cond, report)
%COMPARE_PACES Step 5: mean and SD per condition, speed, and Welch's t-test for stride length and time.
if nargin < 3, report = true; end
for c = cond
    sp = G.(c).L ./ G.(c).T;
    if report
        fprintf('%-6s stride length %.2f +- %.2f m, stride time %.2f +- %.2f s, speed %.2f m/s\n', c, ...
            mean(G.(c).L), std(G.(c).L), mean(G.(c).T), std(G.(c).T), mean(sp));
    end
end
[~, pL] = ttest2(G.normal.L, G.fast.L, 'Vartype', 'unequal');
[~, pT] = ttest2(G.normal.T, G.fast.T, 'Vartype', 'unequal');
if report
    fprintf('stride length p = %.2g, stride time p = %.2g\n', pL, pT);
end
end
