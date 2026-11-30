%% activate repo
% Finds the course folder from this file's own location, so it works on
% every computer without editing. Then moves into it and adds it to the path.

repo_path = fileparts(mfilename('fullpath'));

cd(repo_path);
addpath(genpath(repo_path));
