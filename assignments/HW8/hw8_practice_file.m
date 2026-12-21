function file = hw8_practice_file()
%HW8_PRACTICE_FILE The full path to the practice patient file for the HW 8 competition.
%
%   file = hw8_practice_file();   then   [mean_dose, frac_none] = hw8_entry(file);
%
%   The file is data/HW8/hw8_patients.csv: a header line, then one line per patient with
%   id, ka (1/h), Vmax (mg/L/h) and Km (mg/L). Open it in the Editor or with readtable to look.
%   The hidden files used for scoring have the same columns, but other patients, and not
%   always the same number of them. Your code must work for any such file.
here = fileparts(mfilename('fullpath'));                          % assignments/HW8
file = fullfile(fileparts(fileparts(here)), 'data', 'HW8', 'hw8_patients.csv');
end
