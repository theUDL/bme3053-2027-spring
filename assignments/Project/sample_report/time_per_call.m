function s = time_per_call(f, R)
%TIME_PER_CALL Computing time of one call of f (s). Fast functions take microseconds, too short for one timeit
%   call: run f R times inside each timeit call, divide by R, and take the median of 5 such calls.
if nargin < 2, R = 200; end
f();                                                  % warm up (the first call is slower)
s = median(arrayfun(@(k) timeit(@() repeat_call(f, R)), 1:5)) / R;
end

function repeat_call(f, R)
for r = 1:R
    f();
end
end
