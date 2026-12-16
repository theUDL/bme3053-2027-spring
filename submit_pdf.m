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
cleanup = onCleanup(@() restore(oldCreate, figs, styles));   % runs even if publishing fails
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


function restore(oldCreate, figs, styles)
set(groot, 'defaultFigureCreateFcn', oldCreate);
for k = 1:numel(figs)                          % give the open figures their own theme back
    if isvalid(figs(k)), theme(figs(k), styles(k)); end
end
if isappdata(0, 'submit_pdf_running'), rmappdata(0, 'submit_pdf_running'); end
end
