%% Homework 5.0 - Chapter 2 exercises: control structures
% Name:
% Exercises from Chapter 2 of the course textbook (King and Aljabar, 2017).
% Write each exercise in its own section. Run one section at a time with Ctrl+Enter.

%% Exercise 2.1
hw5_0_2_1

%% Exercise 2.2
hw5_0_2_2

%% Exercise 2.4
hw5_0_2_4

%% Exercise 2.5
grade = input('grade: ','s');
switch grade
    case {'A','a'}
        out = 'Excellent';
    case {'B','b'}
        out = 'Good';
    case {'C','c'}
        out = 'OK';
    case {'D','d'}
        out = 'Below average';
    case {'F','f'}
        out = 'Fail'; 
    otherwise
        out = 'Unknown Grade';
end
disp(out);

%% Exercise 2.6
hw5_0_2_6

%% Exercise 2.9
hw5_0_2_9

%% Exercise 2.10
hw5_0_2_10

%% Exercise 2.12
AIS = [3 0 4 5 3 0];
hw5_0_2_12

%% Submit
% Press Run: this runs the whole script and saves a PDF of it (code, output and figures)
% next to this file. Upload that PDF to Canvas. Keep this section last, above the local functions.
submit_pdf

%% Local functions
% Put every function you write between these lines (a script's functions must come at the end).
% ------------------------------------------- %

% ------------------------------------------- %