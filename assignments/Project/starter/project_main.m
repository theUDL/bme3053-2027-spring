%% BME 3053 Final Project: <your topic>
% Team: <name 1>, <name 2>, <name 3>
%
% The main script only CALLS one function per step, in order, and makes the plots at the end.
% Each step is its own function file in this folder (step1_load.m ... step5_statistics.m).
% Keep your topic's CSV file in this folder too, so the code runs on any computer (the instructor's included).
% For every step, fill in Method / Why / Check in its function file.

clear; close all; clc;
here = fileparts(mfilename('fullpath'));            % this folder
file = 'project1_drug_levels.csv';                  % change to your topic's file
if ~isfile(fullfile(here, file))                    % Run Section runs a temporary copy of this file,
    here = fileparts(which(file));                  % so look for the data on the path instead
end

%% Phase 1: the pipeline (one call per step)
data   = step1_load(fullfile(here, file));          % Step 1: load
grid   = step2_interpolate(data);                   % Step 2: interpolate (fill gaps, even time grid)
area   = step3_integrate(grid);                     % Step 3: integrate
rate   = step4_differentiate(grid);                 % Step 4: differentiate
result = step5_statistics(area, rate);              % Step 5: statistics (compare the groups or conditions)

%% Step 6: plot the results
% Method:            (for example plot, subplot, semilogy, errorbar, boxchart)
% Why:               (what should the viewer see at a glance?)


%% Answer to the question
% In two or three sentences, with numbers:
