function course_setup
%COURSE_SETUP Find the course folder, tell MATLAB where its files are, and move into it.
%   Every homework calls this on its first lines, so you always work inside the course
%   folder (the one that holds activate.m), whichever folder MATLAB started in.
%   A copy of this file sits next to every homework. Leave the copies where they are.

folder = find_up(fileparts(mfilename('fullpath')));
if isempty(folder)
    folder = find_up(pwd);
end
if isempty(folder)
    error('course_setup:notFound', ['Cannot find the course folder. Use the path bar in MATLAB to go to ' ...
        'your bme3053-2027-spring folder, then press Run again.'])
end
run(fullfile(folder, 'activate.m'))
cd(folder)
end

function folder = find_up(folder)
% Walk up from FOLDER until a folder that holds activate.m is found; '' if there is none.
while ~isfile(fullfile(folder, 'activate.m'))
    parent = fileparts(folder);
    if strcmp(parent, folder)
        folder = '';
        return
    end
    folder = parent;
end
end
