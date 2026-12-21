%% HW 8 competition: run your hw8_entry once
% hw8_entry.m is a FUNCTION: pressing Run on it fails with "Not enough input arguments", because
% a function needs its input. This script supplies it: it gets the name of the practice patient
% file and calls your function with it, so you can press Run here, set breakpoints inside
% hw8_entry.m, and profile it.
%
% Run activate once first, so MATLAB can find your hw8_competition folder.
% (Before you have made hw8_entry.m, this script runs the starter instead: about 10 seconds.)
clear; close all;

%% 1. The practice file
% One line per patient: id, ka, Vmax, Km. Type  help hw8_practice_file  for what they mean.
file = hw8_practice_file()

%% 2. Call the dose finder with its input, the file name
if exist('hw8_entry', 'file') == 2
    finder = @hw8_entry;
else
    finder = @hw8_entry_starter;
    disp('No hw8_entry.m found (see HW 8.1, section H), so running hw8_entry_starter.');
end
tic
[mean_dose, frac_none] = finder(file);
t = toc;
fprintf('%s: mean dose %.10f mg/L, %.4f of patients with no safe dose (%.3f s)\n', ...
    func2str(finder), mean_dose, frac_none, t);
if abs(mean_dose - 8.52304609218437) < 1e-9 && abs(frac_none - 0.002) < 1e-12
    disp('Same answer as the starter: correct.')
else
    disp('NOT the same answer as the starter (8.5230460922 and 0.0020): something changed the result.')
end

%% For the full report (the answer check, timeit and your speed-up), run hw8_check_entry in the Command Window.
