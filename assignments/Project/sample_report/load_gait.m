function data = load_gait(file, cond, report)
%LOAD_GAIT Step 1: read the gait file into a table.
%   data = load_gait(file, cond)          prints rows, missing heights and time steps per condition
%   data = load_gait(file, cond, false)   quiet
if nargin < 3, report = true; end
data = readtable(file);
if report
    for c = cond
        r = data(data.condition == c, :);
        fprintf('%-6s %d samples, %d missing heights, time step %.4f to %.4f s\n', c, height(r), ...
            sum(isnan(r.ankle_height_m)), min(diff(r.time_s)), max(diff(r.time_s)));
    end
end
end
