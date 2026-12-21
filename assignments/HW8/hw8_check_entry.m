function result = hw8_check_entry()
%HW8_CHECK_ENTRY Check your hw8_entry on the practice file: is the answer still right, and how fast is it?
%
%   hw8_check_entry          prints a report
%   r = hw8_check_entry;     also returns the numbers in a struct
%
%   It runs your hw8_entry on the practice file (hw8_practice_file), checks that it returns the same
%   answer as the starter, and times it with timeit. It also times hw8_entry_starter once (about
%   10 seconds), so you can see your speed-up. Your entry is scored the same way, but on hidden files
%   with other patients, so code that only works for the practice file will not do well.
%
%   Rules for hw8_entry:
%     - first line: function [mean_dose, frac_none] = hw8_entry(file)
%     - read the patients from the file it is given (the hidden files have other patients and
%       other numbers of patients); keep the settings (doses, C_eff, C_tox, t_end, n_steps)
%     - return exactly the same answer as hw8_entry_starter would for that file
%     - base MATLAB only; no persistent or global variables; no files written, no plots,
%       nothing printed
%     - helper functions go at the end of hw8_entry.m, as local functions

exact_mean_dose = 8.52304609218437;   % hw8_entry_starter on the practice file
exact_frac_none = 0.002;

if exist('hw8_entry', 'file') ~= 2
    error('hw8_check_entry:noEntry', ['There is no hw8_entry.m on the path. Copy hw8_entry_starter.m ' ...
        'to hw8_entry.m (HW 8.1, section H), change its first line to\n' ...
        '  function [mean_dose, frac_none] = hw8_entry(file)\nand run activate.']);
end
file = hw8_practice_file();

% 1. Does it run, and are the answers two numbers?
try
    tic;
    [md, fn] = hw8_entry(file);
    first_run = toc;
catch err
    fprintf(2, 'hw8_entry stopped with an error:\n  %s\n', err.message);
    fprintf(2, 'Fix it (try "dbstop if error" and run again) before timing.\n');
    rethrow(err);
end
if ~(isnumeric(md) && isscalar(md) && isnumeric(fn) && isscalar(fn))
    error('hw8_check_entry:badOutput', 'hw8_entry must return two numbers: mean_dose and frac_none.');
end

% 2. The rules
code = fileread(which('hw8_entry'));
[~, products] = matlab.codetools.requiredFilesAndProducts(which('hw8_entry'));
names = string({products.Name});
toolboxes = names(names ~= "MATLAB");
if ~isempty(toolboxes)
    fprintf(2, 'Warning: hw8_entry uses %s. Entries must use base MATLAB only.\n', strjoin(toolboxes, ', '));
end
if ~isempty(regexp(code, '\<(persistent|global)\>', 'once'))
    fprintf(2, ['Warning: hw8_entry uses persistent or global variables. They could remember the answer ' ...
        'between runs, so entries that use them are not accepted.\n']);
end

% 3. Is the answer still right?
correct = abs(md - exact_mean_dose) < 1e-9 && abs(fn - exact_frac_none) < 1e-12;

% 4. Speed: timeit runs the function several times and returns the typical time.
if first_run < 5
    t_entry = timeit(@() hw8_entry(file));
else
    t_entry = first_run;
end
fprintf('Timing hw8_entry_starter once (about 10 s)...\n');
tic;
hw8_entry_starter(file);
t_starter = toc;

fprintf('\n=== hw8_entry on the practice file (%s) ===\n', file);
fprintf('  mean_dose   %.10f   (correct %.10f)\n', md, exact_mean_dose);
fprintf('  frac_none   %.4f         (correct %.4f)\n', fn, exact_frac_none);
if correct
    fprintf('  answer      CORRECT\n');
else
    fprintf(2, '  answer      WRONG: a faster version must give the same answer as the starter.\n');
end
fprintf('  time        %.4f s   (the starter: %.2f s)\n', t_entry, t_starter);
fprintf('  speed-up    %.0f times faster than the starter\n', t_starter / t_entry);
fprintf('  Scoring: the total time over the hidden files, on the instructor''s computer. A wrong answer on a\n');
fprintf('  hidden file puts the entry below every entry that got them all right.\n\n');

result = struct('mean_dose', md, 'frac_none', fn, 'correct', correct, 'time_s', t_entry, ...
    'starter_time_s', t_starter, 'speedup', t_starter / t_entry);
if nargout == 0
    clear result
end
end
