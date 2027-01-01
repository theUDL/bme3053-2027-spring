function data = step1_load(file)
%STEP1_LOAD Step 1: load the data file into MATLAB.
% Method:            (for example readtable, readmatrix)
% Why:
% Check:             (number of rows, missing values, time steps)
data = readtable(file);
end
