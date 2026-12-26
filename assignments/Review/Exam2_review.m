%[text] # Exam 2 Review (ungraded practice)
%[text] This file is practice for Exam 2. It is **not graded** and it has no checker. The questions are like the ones on past Exam 2 papers, but they are not the same questions.
%[text] **Covers:** Homework 5.1 to 8 and Lectures 5.1 to 9.2: roots of nonlinear equations (bisection, `fzero`, Newton-Raphson), branching, loops, pseudocode and flowcharts, functions, handles, scope and recursion, cell arrays, structs and tables, multi-function programs with `assert`, vectorization, preallocation, debugging, profiling and git. Section I at the end covers measuring error (Lecture 11.1), which past Exam 2 papers asked about.
%[text] **How to work:** do it like an exam. Close your notes, then for each question write your answer **before** you run anything. Replace every `NaN` with a number or with code, and type written answers between the quotes `""`. Then run the section and compare. The solution file shows the answers and the reasoning.
% Ignore this: it is just code that sets up MATLAB for your homework. Run it every time you start working on your homework.
clear; close all; clc;
course_setup;   % finds your course folder and sets MATLAB up
%%
%[text] ## A. Relational operators and branching (HW 5)
%[text] Remember: a comparison gives **logical 1** (true) or **logical 0** (false). `&&` is AND, `||` is OR, `~` is NOT, `~=` is "not equal". An `if` runs the first branch whose condition is true and skips the rest; every `if` and `switch` needs its `end`.
%[text] **A1.** Predict each result as 1 or 0: `7 >= 7`, `3 ~= 3`, `(4 > 2) && (1 > 5)`, `~(2 == 3) || (0 > 1)`.
A1_predictions = [NaN NaN NaN NaN];
A1_matlab = [7 >= 7, 3 ~= 3, (4 > 2) && (1 > 5), ~(2 == 3) || (0 > 1)]
%%
%[text] **A2.** What does this code print for a temperature of 38.4 °C? For 36.0 °C?
%[text] `if temp_c >= 39.5`
%[text] `    disp('high fever')`
%[text] `elseif temp_c >= 38.0`
%[text] `    disp('fever')`
%[text] `elseif temp_c < 35.0`
%[text] `    disp('hypothermia')`
%[text] `else`
%[text] `    disp('normal')`
%[text] `end`
A2_at_38_4 = "";
A2_at_36_0 = "";
%%
%[text] **A3.** Oxygen saturation (SpO2) below 90 % or above 100 % should give a warning. The code below is supposed to do that, but it has a **logic** error. Run it as it is (it prints nothing for 85), then fix the condition.
spo2 = 85;
if (spo2 < 90) && (spo2 > 100)
    disp('Warning: check the sensor or the patient')
end
A3_fixed_condition = "";
%%
%[text] **A4.** Write a `switch` that sets `drug_mg` from the patient's weight class: `"child"` gets 250, `"adult"` gets 500, anything else gets 0.
weight_class = "adult";
drug_mg = NaN;
% A4: write your switch below this line

drug_mg
%%
%[text] ## B. Loops (HW 5)
%[text] **B1.** Predict `total` after this loop: `steps = [2 0 5 1 4]; total = 0; for k = 1:length(steps), total = total + steps(k); end`
B1_prediction = NaN;
%%
%[text] **B2.** Predict the value of `k` after `for k = 3:2:11, end` has finished.
B2_prediction = NaN;
for k = 3:2:11
end
k
%%
%[text] **B3.** Trace this loop by hand: write `asum` after each pass, then the final value.
%[text] `asum = 0;`
%[text] `for a = 1:4`
%[text] `    asum = asum + a^2 - a;`
%[text] `end`
B3_after_each_pass = [NaN NaN NaN NaN];
%%
%[text] **B4.** Describe what happens when this code runs, then change **one** line so that it prints 9 once and stops.
%[text] `A = 10;`
%[text] `while A >= 10`
%[text] `    B = A - 1`
%[text] `end`
B4 = "";
B4_fixed_line = "";
%%
%[text] **B5.** A culture doubles every hour from 1000 cells. Write a `while` loop that counts the hours until it passes 1,000,000 cells.
cells = 1000;
hours = 0;
% B5: write your while loop below this line

hours
%%
%[text] ## C. Roots: bisection, fzero and Newton-Raphson (Lecture 5.1, HW 5 and 6)
%[text] A tumor model gives the time t (in weeks) at which a drug level crosses a threshold as the root of f(t) = t^3 - 4t - 9.
f = @(t) t.^3 - 4*t - 9;
%[text] **C1.** Check that \[2, 3\] brackets a root (the signs of f at the two ends differ), then do **three** bisection iterations by hand. Write the three midpoints.
C1_f_at_ends = [NaN NaN];
C1_midpoints = [NaN NaN NaN];
%%
%[text] **C2.** After iteration 3, what is the absolute relative approximate error in percent between midpoints 2 and 3?
C2_ea_pct = NaN
%%
%[text] **C3.** Newton-Raphson: x\_new = x - f(x)/f'(x). Work out f'(t) by hand, write it as a function handle, then do two iterations from t = 2.
df = NaN;
C3_iterations = [NaN NaN];
%%
%[text] **C4.** Use `fzero` with the bracket \[2, 3\] to find the root.
C4_root = NaN
%%
%[text] **C5.** Give one advantage of bisection over Newton-Raphson, and one advantage of Newton-Raphson over bisection.
C5 = "";
%%
%[text] ## D. Pseudocode and flowcharts (HW 6)
%[text] **D1.** Name the flowchart symbol for each: an oval, a parallelogram, a diamond, a rectangle.
D1 = "";
%%
%[text] **D2.** Write pseudocode (numbered steps in plain English, no MATLAB) for this code, so another programmer could write it in Python.
%[text] `function avg = visit_averages(bp)`
%[text] `% bp: one row per patient; column 1 is the patient ID, columns 2 to end are blood pressure readings`
%[text] `avg = zeros(size(bp, 1), 1);`
%[text] `for i = 1:size(bp, 1)`
%[text] `    avg(i) = mean(bp(i, 2:end));`
%[text] `end`
%[text] `end`
D2 = "";
%%
%[text] **D3.** A flowchart starts with x = 2 and y = 3, then repeats "x = x + y; y = y * 2" while x < 20. Trace it and give the final x and y.
D3_x = NaN;
D3_y = NaN;
%%
%[text] ## E. Functions, handles and scope (HW 6)
%[text] Remember: a function has its own workspace. Variables made inside it (local variables) exist only while it runs. The only way in is through the inputs and the only way out is through the outputs.
%[text] **E1.** Two function files are on the path.
%[text] In `outer.m`: `function m = outer(z)` / `m = 3 + inner(z);` / `end`
%[text] In `inner.m`: `function out = inner(n)` / `out = n^2;` / `end`
%[text] Predict `a = outer(4)`.
E1_prediction = NaN;
%%
%[text] **E2.** Which of these can a MATLAB function have? (a) no inputs, (b) no outputs, (c) several inputs and several outputs. Write the letters.
E2 = "";
%%
%[text] **E3.** Write an anonymous function `bmi` that takes mass in kg and height in m and returns mass/height^2, so that it works on vectors too. Then use it on the three patients below.
mass_kg = [70 85 54];
height_m = [1.75 1.80 1.62];
bmi = NaN;
E3_bmis = NaN
%%
%[text] **E4.** This function is **recursive**: it calls itself. Predict `stepsum(4)`.
%[text] `function s = stepsum(n)`
%[text] `if n <= 1`
%[text] `    s = 1;`
%[text] `else`
%[text] `    s = n + stepsum(n - 1);`
%[text] `end`
%[text] `end`
E4_prediction = NaN;
%%
%[text] **E5.** A script sets `dose = 100` and then calls `y = halve(dose)`, where `halve.m` contains `function out = halve(dose)` / `dose = dose/2;` / `out = dose;` / `end`. What is `dose` in the script afterwards, and why?
E5_dose_after = NaN;
E5 = "";
%%
%[text] **E6.** Recursion (Lecture 8.2; past Exam 2 papers ask this). The Fibonacci sequence is 1, 1, 2, 3, 5, 8, ...: f1 = f2 = 1 and fn = fn-1 + fn-2. Fill in the blanks so that the recursive function below works for any positive integer n, then give `fibonacci(7)`.
%[text] `function f = fibonacci(n)`
%[text] `if n > ____`
%[text] `    f = ______________________;`
%[text] `else`
%[text] `    f = 1;`
%[text] `end`
%[text] `end`
E6_condition = NaN;
E6_recursive_line = "";
E6_fib7 = NaN
%%
%[text] **E7.** Predict `my_poly_value([1 -2 -2 -1 3], -2)` without running it, and say how many times `my_poly_value` is called. (This is Exercise 3.11 from HW 6.0.)
%[text] `function y = my_poly_value(coeffs, x)`
%[text] `if length(coeffs) > 1`
%[text] `    y = x * my_poly_value(coeffs(1:end-1), x) + coeffs(end);`
%[text] `else`
%[text] `    y = coeffs(1);`
%[text] `end`
%[text] `end`
E7_prediction = NaN;
E7_calls = NaN;
%%
%[text] **E8.** How many times is `fibonacci` (from E6) called in total to compute `fibonacci(5)`? Why is this version slow for large n, and what would you use instead? Compute `fibonacci(30)` with a **loop** into `E8_fib30`.
E8_calls = NaN;
E8 = "";
E8_fib30 = NaN
%%
%[text] ## F. Cell arrays, structs and tables (HW 7)
%[text] **F1.** Build a cell array `visit` that holds the name `'Rivera'`, the age 47 and the vector of heart rates `[72 80 77]`. Then get the second heart rate out of it with one line.
visit = NaN
F1_second_hr = NaN
%%
%[text] **F2.** Build a struct `pt` with fields `name` (`"Rivera"`), `age` (47) and `hr` (`[72 80 77]`). Then compute the mean heart rate from it.
pt = NaN
F2_mean_hr = NaN
%%
%[text] **F3.** The table below holds four patients. Write one line each: the ages of all patients, and the number of patients with systolic pressure above 130.
ward = table(["A"; "B"; "C"; "D"], [34; 61; 47; 72], [118; 142; 129; 151], 'VariableNames', ["id", "age", "systolic"]);
F3_ages = NaN
F3_n_high = NaN
%%
%[text] **F4.** What is the difference between `c(2)` and `c{2}` for a cell array `c`?
F4 = "";
%%
%[text] ## G. Multi-function programs and assert (HW 7)
%[text] `assert(condition, message)` does nothing when the condition is true and stops with the message when it is false. A test script calls a function with inputs whose answers you already know.
%[text] **G1.** Write two `assert` lines that test `bmi` from E3: 70 kg and 1.75 m should give about 22.86 (use a tolerance of 0.01), and a vector input should give a vector of the same size.
% G1: write your assert lines below this line (they should run silently)

%%
%[text] **G2.** Why is it better to split a program into several small functions, each with its own test, than to write one long script?
G2 = "";
%%
%[text] ## H. Running programs better: vectorization, preallocation, debugging, profiling and git (HW 8)
%[text] **H1.** Which version is faster, and why?
%[text] `% version 1`
%[text] `for i = 1:100000`
%[text] `    r(i) = sqrt(i);`
%[text] `end`
%[text] `% version 2`
%[text] `r = zeros(1, 100000);`
%[text] `for i = 1:100000`
%[text] `    r(i) = sqrt(i);`
%[text] `end`
H1 = "";
%%
%[text] **H2.** Write one vectorized line (no loop) that does the same as both versions in H1, and time it with `tic` and `toc`.
H2_r = NaN;
%%
%[text] **H3.** The code below should list the positions of glucose readings below 4.0 or above 7.8 mmol/L, but it has bugs. Find them, say what kind of error each one is (syntax or logic), and fix them in `H3_fixed`.
glucose = [5.1 3.6 8.4 6.0 7.9 4.2];
% extremes = [];
% for n = 1:length(glucose)
%     if (glucose(n) > 4.0) && (glucose(n) > 7.8)
%         extremes(end+1) = n;
%     end
% end
H3 = "";
H3_fixed = NaN
%%
%[text] **H4.** What does the MATLAB **Profiler** (`profile on`, run, `profile viewer`) tell you that `tic`/`toc` does not?
H4 = "";
%%
%[text] **H5.** Put these git commands in the order you would use them to save your work to GitHub: `git push`, `git add hw8_entry.m`, `git commit -m "faster peaks"`, `git status`.
H5 = "";
%%
%[text] ## I. Measuring error (Lecture 11.1), on Exam 2
%[text] Measuring error is taught on the Tuesday before the exam, and **it is on Exam 2**. Practice it here.
%[text] - True error: E\_t = true value - approximate value. Relative true error: E\_t / true value (x 100 for %).
%[text] - Approximate error: E\_a = present approximation - previous approximation. Relative approximate error: E\_a / present approximation.
%[text] - At least m significant digits are correct if |e\_a| <= 0.5 x 10^(2-m) %.
%[text] - **Truncation error** comes from approximating a mathematical procedure (a series cut short, a finite step, rectangles for an area). **Round-off error** comes from storing a number with limited digits. \
%[text] **I1.** Three infusion pumps were tested. Pump P delivered 9.80 mL when set to 10.00 mL, pump Q 49.70 mL when set to 50.00 mL, and pump R 99.50 mL when set to 100.00 mL. Find the absolute relative true error of each in percent. Which pump is the most accurate?
I1_errors_pct = [NaN NaN NaN]
I1_best = "";
%%
%[text] **I2.** An iterative method gave 2.4510, then 2.4573. What is the absolute relative approximate error in percent, and how many significant digits are at least correct?
I2_ea_pct = NaN
I2_sig_digits = NaN
%%
%[text] **I3.** Give one example of a truncation error.
I3 = "";
%%
%[text] **I4.** Other things past papers asked: predict `a^b + c`, `b + 1:6` (with a = 1, b = 2, c = 3), and the meaning of the `.5` in `fprintf('%-12.5f\n', x)`.
I4_a_b_c = NaN;
I4_colon = NaN;
I4_fprintf = "";
%%
%[text] ## Before the exam
%[text] - Redo any homework question you got wrong without looking at your old answer.
%[text] - Practice the by-hand parts on paper: tracing loops, bisection and Newton iterations, and predicting output.
%[text] - Work through the practice problems from Lecture 11.1 without notes.
%[text] - **Format:** a paper exam, written in class. Bring a pencil and a calculator. Office hours are in the syllabus. \
fprintf('done!!\n')

%[appendix]{"version":"1.0"}
%---
%[metadata:view]
%   data: {"layout":"inline","rightPanelPercent":40}
%---
