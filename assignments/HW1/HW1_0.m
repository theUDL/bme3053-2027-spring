%[text] # HW 1.0 - Introduction to MATLAB programming!
%[text] Type your name between the quotes on the `student_name` line below, then press **Run**. The pledge is not saved until your name is there.
%%
% The next lines find your course folder (the one that holds activate.m) and set MATLAB up. Leave them as they are.
try
    course_folder = fileparts(matlab.desktop.editor.getActiveFilename);
catch
    course_folder = '';
end
for try_folder = {course_folder, fileparts(mfilename('fullpath')), pwd, fileparts(which('activate'))}
    course_folder = try_folder{1};
    while ~isempty(course_folder) && ~isfile(fullfile(course_folder, 'activate.m')) && ~strcmp(course_folder, fileparts(course_folder))
        course_folder = fileparts(course_folder);
    end
    if ~isempty(course_folder) && isfile(fullfile(course_folder, 'activate.m'))
        break
    end
end
if isempty(course_folder) || ~isfile(fullfile(course_folder, 'activate.m'))
    error('Cannot find the course folder. Use the path bar in MATLAB to go to your bme3053-2027-spring folder, then press Run again.')
end
run(fullfile(course_folder, 'activate.m'))
cd(course_folder)
%%
student_name = 'ENTER YOUR NAME HERE';
%[text] Now click **Run**. When you have finished checking off all the pledge items and setting your comfort level with coding, X out of the window (close it) to save the pledge.
%%
%[text] ## Pledge strings

pledge_items = ["I will be courteous, respectful & humble in everything I do.",... %[output:group:74dcaba4] %[output:3773d0b5]
    "I will do my best in this course.",... %[output:3773d0b5]
    "I will be responsible and work hard in order to succeed.",... %[output:3773d0b5]
    "I will work diligently with discipline.",... %[output:3773d0b5]
    "I will learn and apply computer programming.",... %[output:3773d0b5]
    "I will try as hard as I can on my own first."]; %[output:group:74dcaba4] %[output:3773d0b5]
%%
%[text] ## create UI object

fig = uifigure('Name', 'BME 3053 Pledge',...
    'Position', [100 100 760 660]);

fig.UserData.syllabusRead = false;
fig.UserData.sliderMoved  = false;
%%
%[text] ## Step 1: read the syllabus
%[text] Scroll all the way to the end of the syllabus. Only then can you continue to the pledge.

syllabusPanel = uipanel(fig, ...
    'Title', 'Step 1: Read the syllabus - scroll to the end to continue', ...
    'Position', [20 70 720 570],...
    'FontWeight','bold');

syllabusView = uihtml(syllabusPanel, ...
    'HTMLSource', fullfile(pwd, 'data', 'syllabus', 'syllabus.html'), ...
    'Position', [5 5 708 540]);

agreeBtn = uibutton(fig, ...
    'Text', 'Scroll to the end of the syllabus to continue', ...
    'Position', [180 20 400 34], ...
    'FontWeight', 'bold', ...
    'Enable', 'off');

syllabusView.DataChangedFcn = @(src,~) syllabusScrolled(src, agreeBtn);
%%
%[text] ## Step 2: the pledge (hidden until the syllabus is read)

pledgePanel = uipanel(fig, ...
    'Title', 'Read and check pledge items', ...
    'Position', [20 20 440 340],...
    'FontWeight','bold', ...
    'Visible', 'off');

n = numel(pledge_items);
boxes = gobjects(1, n);
top = pledgePanel.Position(4) - 50;
for k = 1:n
    boxes(k) = uicheckbox(pledgePanel, ...
        'Text', pledge_items{k}, ...
        'Position', [15, top - 30*(k-1), 410, 22]);
end

uilabel(pledgePanel, ...
    'Position', [15 80 410 22], ...
    'Text', 'Syllabus read to the end and acknowledged', ...
    'FontAngle', 'italic', ...
    'HorizontalAlignment', 'center');

pledgeLabel = uilabel(pledgePanel, ...
    'Position', [15 30 410 40], ...
    'Text', '', ...
    'FontSize', 16, ...
    'FontWeight', 'bold', ...
    'HorizontalAlignment', 'center');

for k = 1:n
    boxes(k).ValueChangedFcn = @(~,~) checkPledge(boxes, pledgeLabel, student_name);
end

sliderPanel = uipanel(fig, ...
    'Title', 'Set your comfort level with coding', ...
    'Position', [480 20 240 340],...
    'FontWeight','bold', ...
    'Visible', 'off');

sld = uislider(sliderPanel, ...
    'Orientation', 'vertical', ...
    'Position', [55 30 3 240], ...
    'Limits', [0 10], ...
    'Value', 5, ...
    'MajorTicks', [0 2.5 5 7.5 10], ...
    'MajorTickLabels', {'0','2.5','5.0','7.5','10.0'});

comfort = uilabel(sliderPanel, ...
    'Position', [150 150 120 24], ...
    'Text', sprintf('%.1f / 10', sld.Value), ...
    'FontSize', 14, ...
    'FontWeight', 'bold');

sld.ValueChangingFcn = @(src, event) set(comfort, 'Text', ...
    sprintf('%.1f / 10', event.Value));
sld.ValueChangedFcn  = @(src, event) markSlider(fig, comfort, event.Value);

agreeBtn.ButtonPushedFcn = @(~,~) showPledge(fig, syllabusPanel, agreeBtn, pledgePanel, sliderPanel);
fig.CloseRequestFcn  = @(~,~) closePledge(fig, boxes, student_name);
%%
%[text] ### Once you have checked every item and moved the slider, close the pledge window. Closing it saves a picture of your pledge (`HW1_0_Pledge_<date>.png`) in the `assignments/HW1` folder. Upload that picture to Canvas.
%%
function syllabusScrolled(src, agreeBtn)
% the syllabus page reports back once it has been scrolled to the bottom
d = src.Data;
if isstruct(d) && isfield(d, 'reachedEnd') && isequal(d.reachedEnd, true)
    agreeBtn.Enable = 'on';
    agreeBtn.Text = 'I have read the syllabus - continue to the pledge';
end
end

function showPledge(fig, syllabusPanel, agreeBtn, pledgePanel, sliderPanel)
fig.UserData.syllabusRead = true;
delete(syllabusPanel);
delete(agreeBtn);
fig.Position(3:4) = [760 380];
pledgePanel.Visible = 'on';
sliderPanel.Visible = 'on';
end

function checkPledge(boxes, pledgeLabel, student_name)
if all([boxes.Value])
    pledgeLabel.Text = sprintf('Pledged by: %s', student_name);
else
    pledgeLabel.Text = '';
end
end

function markSlider(fig, comfort, value)
fig.UserData.sliderMoved = true;
comfort.Text = sprintf('%.1f / 10', value);
end

function closePledge(fig, boxes, student_name)
syllabusRead = fig.UserData.syllabusRead;
allChecked = all([boxes.Value]);
sliderSet  = fig.UserData.sliderMoved;
nameSet    = ~isempty(strtrim(student_name)) && ~strcmpi(strtrim(student_name), 'ENTER YOUR NAME HERE');

if syllabusRead && allChecked && sliderSet && nameSet
    folder = fullfile('assignments', 'HW1');
    d = char(datetime('now', 'Format', 'uuuu-MM-dd'));
    filename = fullfile(folder, sprintf('HW1_0_Pledge_%s.png', d));
    exportapp(fig, filename);
    fprintf('Saved %s\n', filename);
    delete(fig);
    return
end

missing = strings(0);
if ~syllabusRead, missing(end+1) = "scroll to the end of the syllabus and click continue"; end
if ~allChecked,  missing(end+1) = "check every pledge item"; end
if ~sliderSet,   missing(end+1) = "move the comfort slider"; end
if ~nameSet,     missing(end+1) = "close this window, type your name on the student_name line and run the file again"; end
msg = "Your pledge will not be saved. Still to do: " + strjoin(missing, ", ") + ".";

choice = uiconfirm(fig, msg, 'Pledge not complete', ...
    'Options', {'Keep working', 'Close without saving'}, ...
    'DefaultOption', 1, 'CancelOption', 1);
if strcmp(choice, 'Close without saving')
    delete(fig);
end
end

%[appendix]{"version":"1.0"}
%---
%[metadata:view]
%   data: {"layout":"onright"}
%---
%[output:3773d0b5]
%   data: {"dataType":"matrix","outputData":{"columns":6,"header":"1×6 string array","name":"pledge_items","rows":1,"type":"string","value":[["I will be courteous, respectful & humble in everything I do.","I will do my best in this course.","I will be responsible and work hard in order to succeed.","I will work diligently with discipline.","I will learn and apply computer programming.","I will try as hard as I can on my own first."]]}}
%---
