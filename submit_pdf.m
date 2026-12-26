function submit_pdf(file)
%SUBMIT_PDF Save a PDF of a homework script (code, output and figures) to upload to Canvas.
%   Put these two lines at the end of a homework script (before any local functions) and press Run:
%
%       %% Submit
%       submit_pdf
%
%   MATLAB runs the whole script once more from the top and saves a PDF with the same name as the
%   script, in the same folder (for example HW3_0_exercises.pdf). Upload that PDF to Canvas. It is
%   replaced every time you run, so the newest one is always there.
%
%   If the script stops on an error, the Run never reaches the last line. Then type, in the
%   Command Window,
%       submit_pdf('HW3_0_exercises.m')
%   The PDF is still made, and the error is shown in it under the exercise that caused it.
%
%   Plots are drawn on a white background in the PDF, even if MATLAB uses the dark theme.
%
%   Scripts that read from the keyboard with input: press Run and answer the questions as usual.
%   The run that makes the PDF does not ask again; each  x = input(...)  line gets the value x had
%   after your Run, and the PDF shows it after the prompt. If there is no such value (for example
%   you typed submit_pdf in a fresh MATLAB), a small window asks for it.

if isappdata(0, 'submit_pdf_running')   % this is the run that publish makes: do nothing
    return
end
if nargin < 1 || isempty(file)
    file = callerFile();
end
file = char(file);
if ~isfile(file) || isempty(fileparts(file))   % a bare name: find it on the path
    found = which(file);
    if ~isempty(found), file = found; end
end
if ~isfile(file)
    error('submit_pdf:noFile', 'Could not find %s.', file);
end
[folder, name] = fileparts(file);
fprintf('Making a PDF of %s.m (this runs the whole script once more)...\n', name);

setappdata(0, 'submit_pdf_running', true);
oldCreate = get(groot, 'defaultFigureCreateFcn');
set(groot, 'defaultFigureCreateFcn', @(f, ~) theme(f, 'light'));   % white plots print well
figs = findall(groot, 'Type', 'figure');      % figures left open from the Run are reused too
styles = strings(size(figs));
for k = 1:numel(figs)
    styles(k) = figs(k).Theme.BaseColorStyle;
    theme(figs(k), 'light');
end
setappdata(0, 'submit_pdf_answers', workspaceValues());   % what the Run left, for input
standIn = writeInputStandIn();
oldWarn = warning('off', 'MATLAB:dispatcher:nameConflict');
addpath(standIn);                             % only for this PDF run; removed by restore
cleanup = onCleanup(@() restore(oldCreate, figs, styles, standIn, oldWarn));   % runs even if publishing fails
opts = struct('format', 'pdf', 'outputDir', folder, 'showCode', true, ...
    'catchError', true, 'figureSnapMethod', 'print', 'maxOutputLines', 200);
pdfFile = publish(file, opts);
clear cleanup
fprintf('Saved %s\nUpload this PDF to Canvas.\n', pdfFile);
end


function file = callerFile()
% The script that called submit_pdf, else the file open in the editor.
st = dbstack('-completenames');
file = '';
if numel(st) >= 3, file = st(3).file; end   % 1 = callerFile, 2 = submit_pdf, 3 = the script
if isempty(file)
    try
        file = matlab.desktop.editor.getActiveFilename;
    catch
    end
end
if isempty(file) || ~isfile(file)
    error('submit_pdf:noFile', ['Could not tell which script to save. Press Run in the script, ' ...
        'or type for example  submit_pdf(''HW3_0_exercises.m'')  in the Command Window.']);
end
end


function restore(oldCreate, figs, styles, standIn, oldWarn)
set(groot, 'defaultFigureCreateFcn', oldCreate);
for k = 1:numel(figs)                          % give the open figures their own theme back
    if isvalid(figs(k)), theme(figs(k), styles(k)); end
end
if contains(path, standIn), rmpath(standIn); end   % the real input is back
if isfolder(standIn), rmdir(standIn, 's'); end
warning(oldWarn);
if isappdata(0, 'submit_pdf_running'), rmappdata(0, 'submit_pdf_running'); end
if isappdata(0, 'submit_pdf_answers'), rmappdata(0, 'submit_pdf_answers'); end
end


function values = workspaceValues()
% The variables in the base workspace (where Run puts them), by name.
values = struct();
names = evalin('base', 'who');
for k = 1:numel(names)
    values.(names{k}) = evalin('base', names{k});
end
end


function folder = writeInputStandIn()
% Write a stand-in for input into a temporary folder. It is on the path only while publish runs,
% and it is never in the course folder (activate puts the whole course folder on the path).
folder = fullfile(tempdir, 'submit_pdf_input');
if ~isfolder(folder), mkdir(folder); end
code = {
'function v = input(prompt, varargin)'
'% Stand-in for input while submit_pdf makes a PDF; submit_pdf deletes it afterwards.'
'% It answers  x = input(...)  with the value x had after your Run, so the PDF run does not wait.'
'if ~isappdata(0, ''submit_pdf_answers'')'
'    v = builtin(''input'', prompt, varargin{:});'
'    return'
'end'
'answers = getappdata(0, ''submit_pdf_answers'');'
'asText = ~isempty(varargin) && strcmpi(varargin{1}, ''s'');'
'name = '''';'
'where = '''';'
'st = dbstack(''-completenames'');'
'if numel(st) >= 2 && isfile(st(2).file)'
'    where = sprintf('' (%s, line %d)'', st(2).name, st(2).line);'
'    lines = readlines(st(2).file);'
'    if st(2).line <= numel(lines)'
'        tok = regexp(lines(st(2).line), ''(\w+)\s*=\s*input\s*\('', ''tokens'', ''once'');'
'        if ~isempty(tok), name = char(tok{1}); end'
'    end'
'end'
'if ~isempty(name) && isfield(answers, name)'
'    v = answers.(name);'
'else'
'    try'
'        txt = inputdlg(prompt, [''Answer for the PDF'' where]);'
'    catch'
'        txt = {};'
'    end'
'    if isempty(txt)'
'        error(''submit_pdf:noAnswer'', [''No answer for input%s. Press Run in the script and '' ...'
'            ''answer the questions; the PDF then uses those answers.''], where);'
'    end'
'    if asText, v = txt{1}; else, v = str2num(txt{1}); end %#ok<ST2NM>'
'end'
'if ischar(v) || isstring(v), shown = char(v); else, shown = mat2str(v); end'
'fprintf(''%s%s\n'', prompt, shown);'
'end'
};
fid = fopen(fullfile(folder, 'input.m'), 'w');
fprintf(fid, '%s\n', code{:});
fclose(fid);
end
