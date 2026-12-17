%[text] # Exam 1 Review (ungraded practice)
%[text] This file is practice for Exam 1. It is **not graded** and it has no checker. The questions are like the ones on past Exam 1 papers, but they are not the same questions.
%[text] **Covers:** Homework 1.1 to 4.1 and Lectures 1.1 to 4.1. Section I covers more functions that the homework used only briefly, or not at all. Section J practices four short topics the homework does not cover (`log` against `log10`, `nthroot`, `logspace` and the hyperbolic functions). Section K practices the Week 4 material: reading data files, distributions, `atan2` and triangular systems.
%[text] **How to work:** do it like an exam. Close your notes, then for each question write your answer **before** you run anything. Replace every `NaN` with a number or with code, and type written answers between the quotes `""`. Then run the section (**Ctrl+Enter**, or **Cmd+Enter** on a Mac) and compare. The answers are in the solution file, which will be posted after you have had time to try. On the exam you will do the "predict" questions on paper, so practice them on paper.
% Ignore this: it is just code that sets up MATLAB for your homework. Run it every time you start working on your homework.
clear; close all; clc;
course_setup;   % finds your course folder and sets MATLAB up
%%
%[text] ## A. Variables and assignment (HW 1 and 2)
%[text] Remember: `=` means "work out the right-hand side, then store it in the variable on the left". It copies a value; it does not connect two variables. A later assignment replaces the old value.
%[text] **A1.** Predict the values of `p` and `q` after these lines run.
%[text] `p = 12; q = 30;`
%[text] `p = q;`
%[text] `q = p;`
A1_p = NaN;
A1_q = NaN;
%%
%[text] **A2.** Predict what MATLAB prints for `dose = 40; dose = dose + 15; dose`.
A2_prediction = NaN;
%%
%[text] **A3.** Write three lines that **swap** the values of `hr_left` and `hr_right` (use a third variable).
hr_left = 72;
hr_right = 95;
% A3: write your three lines below this line

hr_left
hr_right
%%
%[text] **A4.** Which of these are allowed variable names? Write the letters of the valid ones, for example "a, c".
%[text] (a) `heart_rate`  (b) `3rd_patient`  (c) `bp-systolic`  (d) `Temp2`  (e) `max value`
A4 = "";
%%
%[text] **A5.** Order of operations. Predict `10 - 6 / 2 ^ 2 * 4`, then type the expression on the second line to check.
A5_prediction = NaN;
A5_matlab = NaN
%%
%[text] ## B. Built-in functions (HW 2)
%[text] **B1.** Predict each value, then replace the `NaN`s with the calls to check: `round(36.5)`, `ceil(4.01)`, `floor(-1.2)`, `round(98.456, 1)`.
B1_predictions = [NaN NaN NaN NaN];
B1_matlab = [NaN NaN NaN NaN]
%%
%[text] **B2.** An IV bag holds 250 mL and a patient needs 1100 mL. How many bags must be opened? Use a rounding function.
bags_needed = NaN
%%
%[text] **B3.** Predict which of these is exactly 1, then check: `sin(90)`, `sind(90)`, `sin(pi/2)`, `sin(deg2rad(90))`.
B3_prediction = "";
B3_values = [NaN NaN NaN NaN]
%%
%[text] **B4.** A force of 600 N acts on a tendon at 35 degrees to the bone. The part of the force along the bone is `600*cos(angle)`. Compute it in newtons (the angle is in degrees).
force_along_N = NaN
%%
%[text] ## C. Arrays and indexing (HW 3 and 4)
%[text] **C1.** Predict how many elements each vector has: `2:2:20`, `0:0.1:1`, `linspace(0, 5, 6)`, `10:-3:0`. Then check with `numel`.
C1_predictions = [NaN NaN NaN NaN];
C1_matlab = [NaN NaN NaN NaN]
%%
%[text] The matrix `lab` holds blood results for four patients. Each **row** is a patient; the columns are glucose (mg/dL), sodium (mmol/L) and potassium (mmol/L).
lab = [ 92 140 4.1;
       180 135 3.4;
       101 146 5.6;
        88 138 4.4];
%[text] **C2.** Predict, then check: `lab(3, 2)`, the size of `lab(:, 1)`, and `lab(end, end)`.
C2_value = NaN;
C2_size = [NaN NaN];
C2_last = NaN;
%%
%[text] **C3.** Write one line each: all of patient 2's results, the potassium of every patient, and the glucose and sodium of patients 1 and 2.
patient2 = NaN
potassium = NaN
glu_na_12 = NaN
%%
%[text] **C4.** Glucose above 125 mg/dL is high. Use logical indexing to get the high glucose values, and `sum` to count them.
high_glucose = NaN
n_high = NaN
%%
%[text] **C5.** Find the highest sodium and which patient (row) has it, using two outputs from `max`.
max_sodium = NaN
which_patient = NaN
%%
%[text] **C6.** Predict what `w` looks like after each line, then run. Write your final prediction as a vector.
%[text] `w = [5 6 7];`  `w(5) = 9;`  `w(2) = [];`
C6_prediction = NaN;
%%
%[text] **C7.** Predict the transpose of `x = [3 1 4; 1 5 9]`, then check.
C7_prediction = NaN;
x = [3 1 4; 1 5 9];
x_transposed = NaN
%%
%[text] ## D. Element-wise operations (HW 3)
%[text] `*`, `/` and `^` between arrays are **matrix** operations. Put a dot in front (`.*`, `./`, `.^`) to work element by element.
%[text] **D1.** Four patients weigh `mass_kg` and are `height_m` tall. Compute all four BMIs with one line.
mass_kg = [55 72 90 64];
height_m = [1.60 1.75 1.82 1.68];
bmi = NaN
%%
%[text] **D2.** Predict which of these lines give an error, then try each in the Command Window: (a) `mass_kg * height_m`  (b) `mass_kg .* height_m`  (c) `mass_kg * 2`  (d) `height_m ^ 2`. Write the letters, for example "a, b".
D2 = "";
%%
%[text] **D3.** The dose of a drug is 0.5 mg per kg for each patient in `mass_kg`. Doses are given to the nearest whole mg. Compute the doses and the total amount of drug needed.
doses_mg = NaN
total_mg = NaN
%%
%[text] ## E. Data types and displaying results (HW 3)
%[text] **E1.** Predict the class of each: `t = 7`, `s = 'ECG'`, `ok = 7 > 3`. Write them as text, for example "double, char, logical".
E1 = "";
%%
%[text] **E2.** Predict what `word(3:6)` gives for `word = 'Ultrasound'`, then check.
word = 'Ultrasound';
E2_prediction = "";
E2_matlab = NaN
%%
%[text] **E3.** Use `disp` and `num2str` to print "The mean glucose is 115.25 mg/dL", taking the number from `lab` (do not type it).
% E3: write your line below this line

%%
%[text] **E4.** Use `fprintf` to print "Patient 3: K = 5.6 mmol/L" with the patient number as an integer and the potassium with one decimal place, both taken from variables.
p = 3;
% E4: write your line below this line

%%
%[text] ## F. Plots and fitting a line (HW 3 and 4)
%[text] **F1.** Predict, then check: `t = 0:pi/8:2*pi; plot(t, cos(t), 'go')`. How many points are drawn, what color and marker, and is there a line between them?
F1 = "";
%%
%[text] **F2.** A drug's concentration falls as `c = 50*exp(-0.3*t)` mg/L, and a second drug as `c2 = 30*exp(-0.1*t)`. Plot both for t from 0 to 12 h with 100 points, drug 1 as a solid black line and drug 2 as red dashes. Add a title, axis labels with units and a legend.
% F2: write your code below this line

%%
%[text] **F3.** A clinic measured resting heart rate (bpm) against hours of exercise per week for eight people. Plot the data as markers, fit a straight line with `polyfit`, and estimate the heart rate of someone who exercises 5 hours a week.
exercise_h = [0 1 2 3 4 6 7 8];
rest_hr = [78 76 74 71 70 66 63 62];
fit_p = NaN
hr_at_5h = NaN
%%
%[text] **F4.** What does the slope `fit_p(1)` mean? Give its units.
F4 = "";
%%
%[text] ## G. Matrix algebra (HW 3 and 4)
%[text] **G1.** By hand: `A = [2 1; 0 3]` and `B = [1 4; 2 -1]`. Work out `A*B` and `A.*B` on paper, then check.
A = [2 1; 0 3];
B = [1 4; 2 -1];
G1_AB = NaN
G1_AdotB = NaN
%%
%[text] **G2.** `C` is 3-by-2 and `D` is 2-by-4. Which of `C*D` and `D*C` is allowed, and what size is the result? Write your answer as text.
G2 = "";
%%
%[text] **G3.** The inverse of a 2-by-2 matrix `[a b; c d]` is `[d -b; -c a] / (a*d - b*c)`, and `a*d - b*c` is the **determinant**. Find the inverse of `M = [4 7; 2 6]` by hand, then check with `inv(M)`. What should `M*inv(M)` give?
M = [4 7; 2 6];
G3_det = NaN;
G3_inverse = NaN
%%
%[text] **G4.** A pharmacist needs 500 mL of a 12% glucose solution and has 5% and 25% solutions. Write the two equations, then solve them with `\`. How many mL of each?
A_mix = NaN;
b_mix = NaN;
volumes_ml = NaN
%%
%[text] **G5.** Three electrodes on a CT phantom sit at a point that satisfies these three equations (mm). Solve for the point.
%[text] `2x + y - z = 3`,  `x - 3y + 2z = 10`,  `3x + 2y + z = 7`
point_mm = NaN
%%
%[text] **G6.** `rank([1 2 3; 2 4 6; 0 1 1])`: predict it, then check. Are the three rows linearly independent?
G6_prediction = NaN;
G6 = "";
%%
%[text] **G7.** A force on an implant is `[6 2 3]` N. Find its size with `norm` and the unit vector in the same direction.
force = [6 2 3];
force_size = NaN
force_unit = NaN
%%
%[text] ## H. Reading and fixing code (HW 1 to 4)
%[text] **H1.** An interviewer asks you to comment every line of this script. Copy it below and add a comment to each line saying what it does. (The file `knee_flexion.mat` from Lecture 3.1 holds an array `left_knee_flexion` whose first column is time in s and second column is knee angle in degrees.)
%[text] `load('knee_flexion.mat');`
%[text] `t = left_knee_flexion(:, 1);`
%[text] `angle = left_knee_flexion(:, 2);`
%[text] `[lowest, k] = min(angle);`
%[text] `fprintf('Minimum %.1f degrees at %.2f s\n', lowest, t(k));`
H1 = "";
%%
%[text] **H2.** This script should plot a fever curve for 24 hours, but it has three errors. Uncomment it, fix it, and run it.
% hours = 0:24
% temp_C = 37 + 1.5*sin(pi*hours/12) .* exp(-hours/24;
% plot(hours, temp_C, 'b-'
% xlabel(Time (h))
% ylabel('Temperature (\circC)')
H2 = "";
%%
%[text] ## I. More functions to know for Exam 1
%[text] The homework used some of these only briefly, or not at all. Read this section so that none of them surprises you.
%[text] **Random numbers.** `rand(r, c)` makes an r-by-c matrix of random numbers spread evenly (uniformly) between 0 and 1. `a + (b-a)*rand(r, c)` spreads them between a and b. `randi(imax, r, c)` makes random **whole** numbers from 1 to imax. `rng(0)` fixes the starting point so that you get the same "random" numbers every run.
%[text] **Keyboard input.** `h = input('Enter height in m: ')` prints the prompt and waits for the user to type a number. `name = input('Name: ', 's')` reads text. (It is shown here as text because it waits for the keyboard.)
%[text] **Log axes.** `semilogy(x, y)` is `plot` with a logarithmic y axis. Exponential growth or decay then looks like a straight line. `semilogx` and `loglog` do the same for the x axis and for both.
%[text] **Logical operators.** `~` is NOT, `~=` is "not equal", `==` is "equal" (one `=` assigns, two compare). `&&` is AND and `||` is OR for single true/false values; `&` and `|` do the same element by element on arrays.
%[text] **More functions.** `isprime(n)` gives true for a prime number. `inv(A)` and `det(A)` give the inverse and the determinant. `dot(a, b)` is the dot product and `cross(a, b)` the cross product. `find(v > 3)` gives the **positions** of the elements that are true. `flip(v)` reverses a vector. `rref(A)` gives the reduced row echelon form, which solves a system by Gauss-Jordan elimination. `int16(x)` stores x as a 16-bit whole number (rounded, between -32768 and 32767) instead of a `double`.
%[text] ### Example
rng(0);
dice = randi(6, 1, 5)
between_1_and_10 = 1 + 9*rand(2, 3)
both = (5 > 3) && (2 == 3)
either = (5 > 3) || (2 == 3)
prime_check = isprime([7 9 11])
positions = find([4 1 8 2 9] > 3)
reversed = flip([4 1 8 2 9])
small_int = int16(3.7)
small_class = class(small_int)
semilogy(0:10, 2.^(0:10), 'b-o'); xlabel('Hour'); ylabel('Cells (log scale)')
%%
%[text] # Your turn
%[text] **I1.** Describe in words what `5 + rand(4, 2)*10` makes (size and range).
I1 = "";
%%
%[text] **I2.** Predict, then check: `~(3 > 2)`, `4 ~= 4`, `(2 > 1) || (1/0 > 5)`.
I2_predictions = [NaN NaN NaN];
%%
%[text] **I3.** Use `find` to get the positions (patient numbers) of the potassium values in `lab` above 5.0 mmol/L.
high_k_patients = NaN
%%
%[text] **I4.** Use `rref` to solve the glucose mixing problem from G4: the last column of `rref([A_mix b_mix])` holds the answer. Do you get the same volumes?
G4_check = NaN
%%
%[text] **I5.** Predict `int16(-2.5)`, `int16(40000)` and `class(int16(5) + 2)`. Check them in the Command Window.
I5 = "";
%%
%[text] ## J. More logarithms, roots, log spacing and hyperbolic functions
%[text] The homework does not cover these four short topics. Practice them here.
%[text] **Two traps: `log` and roots of negative numbers.**
%[text] - On a calculator the **log** key is usually base 10. In MATLAB, `log` is the natural log (base e), and the base-10 log is `log10`. Typing `log` when you mean `log10` gives no error, just a number about 2.3 times too big.
%[text] - A root is a fractional power: the cube root of x is `x^(1/3)`. For a **negative** x, MATLAB's `^` returns a **complex** number (it picks a root that is not on the real number line), not the real root you expect. `nthroot(x, n)` always gives the **real** n-th root, so use it whenever x can be negative. (`sqrt` of a negative number is complex in any case, because no real number squared is negative.) \
%[text] **Points spaced on a log scale.** `linspace(a, b, n)` spaces n points evenly: the same **difference** between neighbors. When a quantity spans several powers of ten (drug doses from 0.1 to 1000 mg, sound frequencies from 20 to 20000 Hz) you want the same **ratio** between neighbors instead. `logspace(a, b, n)` gives n points from 10^a to 10^b, evenly spaced on a log scale. Note that a and b are the **powers**: `logspace(0, 2, 3)` is `[1 10 100]`. Plot such data with `semilogx`, so that the points are evenly spread along the axis.
%[text] **Hyperbolic functions.** `sinh`, `cosh` and `tanh` (hyperbolic sine, cosine and tangent) have names like the trigonometric functions, but they are built from exponentials, not from angles:
%[text] sinh(x) = (e^x - e^-x)/2,   cosh(x) = (e^x + e^-x)/2,   tanh(x) = sinh(x)/cosh(x).
%[text] - They take any number, not an angle, so there is no degree version.
%[text] - `cosh` is the shape of a cable or a tube that hangs freely between two supports (a **catenary**), such as IV tubing between two poles.
%[text] - `tanh` is an S-shaped curve that rises from 0 and levels off at 1 (and goes to -1 for negative x). It is a handy model for a response that **saturates**, such as the fraction of receptors a drug occupies as the dose increases. Its inverse is `atanh`. \
%[text] ### Example
natural_of_e_squared = log(exp(2))
base10_of_1000 = log10(1000)
cube_root_of_27 = [27^(1/3), nthroot(27, 3)]
freq_Hz = logspace(1, 4, 4)
x_hyp = linspace(-3, 3, 61);
clf
plot(x_hyp, sinh(x_hyp), x_hyp, cosh(x_hyp), x_hyp, tanh(x_hyp))
legend('sinh', 'cosh', 'tanh', 'Location', 'north')
ylim([-5 5])
grid on
title('The hyperbolic functions')
%%
%[text] # Your turn
%[text] **J1.** A lab protocol says a sample was diluted 100-fold and asks for the base-10 log of the dilution. A student types `log(100)`. Store what the student gets and what the protocol wanted.
log_typed = NaN
log_wanted = NaN
%%
%[text] **J2.** Calculate the cube root of -8 twice: once with the `^` operator and once with `nthroot`. Which one gives -2?
cube_root_power = NaN
cube_root_nthroot = NaN
%%
%[text] **J3.** A dose-finding study tests 9 doses from 0.1 mg to 1000 mg, evenly spaced on a log scale. Make them with `logspace`.
doses_log = NaN
%%
%[text] **J4.** A drug's effect is modeled as the fraction of the maximum response R = tanh(d / 25), where d is the dose in mg. Calculate R for the doses below, then use `atanh` to find the dose that gives 90 % of the maximum response (R = 0.9).
dose_mg = [10 25 50 100];
response_J4 = NaN
dose_90_J4 = NaN
%%
%[text] ## K. Week 4: data files, distributions, angles and triangular systems (HW 4.0)
%[text] Exam 1 includes the Week 4 material. These questions practice it in a different form from the homework.
%[text] **K1.** A hospital lab logs how long each blood sample takes from arrival to result. The file `lab_turnaround.csv` has a header line `sample,ward,minutes`; the ward column is text (ER, ICU, Ward 4). Read the file twice: into a table `T` with `readtable` and into a matrix `M` with `readmatrix`. Then look at both in the Workspace.
f = fullfile('data', 'Review', 'lab_turnaround.csv');
T = NaN
M = NaN
%%
%[text] What happened to the ward column and to the column names in `M`? When would you choose each function?
K1 = "";
%%
%[text] **K2.** First take the turnaround times out of your table: replace the `NaN` on the first line with `T.minutes`. Most samples take about half an hour, but two take much longer.
%[text] - (a) Before you calculate anything: which will be larger, the mean or the median? Why?
%[text] - (b) Calculate both.
%[text] - (c) Draw a `histogram` of `minutes` with a title and an x label with units. \
minutes = NaN;       % change NaN to T.minutes
K2_prediction = "";
turnaround_mean = NaN
turnaround_median = NaN
clf
% K2: write your histogram commands between these lines
% ------------------------------------------- %

% ------------------------------------------- %
%%
%[text] Is the distribution symmetric, right-skewed or left-skewed? Which number, the mean or the median, better describes a typical sample, and why?
K2 = "";
%%
%[text] **K3.** The force on a hip implant points down and to the left: `Fx = -2` N and `Fy = -2` N. Predict the angle that `atand(Fy/Fx)` gives and the angle that `atan2d(Fy, Fx)` gives (degrees from the +x axis), then calculate both.
Fx = -2;
Fy = -2;
K3_prediction = [NaN NaN];
angle_atand = NaN
angle_atan2d = NaN
%%
%[text] Which angle is the true direction of the force, and why does the other one go wrong?
K3 = "";
%%
%[text] **K4.** On paper, solve this upper-triangular system by back substitution. Start from the last equation and work up. Write each step, then store your three values.
%[text]{"align":"center"} $\begin{array}{rcrcrcr} 3x_1 & + & x_2 & - & 2x_3 & = & 1 \\\\ & & 2x_2 & + & x_3 & = & 11 \\\\ & & & & 5x_3 & = & 15 \end{array}$
x_by_hand = [NaN; NaN; NaN];
%%
%[text] Now check your answer: write the system as `U*x = c` and solve it with `\`.
U = NaN;
c = NaN;
x_check = NaN
%%
%[text] **K5.** Two systems with two unknowns. Calculate the determinant of each matrix. Which system does **not** have exactly one solution, and how does the determinant tell you? (Try `S1\r` too, and read what MATLAB says.)
S1 = [1 2; 2 4];
S2 = [1 2; 3 4];
r = [3; 6];
det_S1 = NaN
det_S2 = NaN
K5 = "";
%%
%[text] ## Before the exam
%[text] - Redo any homework question you got wrong without looking at your old answer.
%[text] - Practice the by-hand parts on paper: `A*B`, the 2-by-2 inverse, predicting output, and transposes.
%[text] - Work through the Exam 1 practice exam (`practice/Exam1_Practice_Exam.pdf`, released in Week 4) without notes.
%[text] - **Format:** a paper exam, written in class. Bring a pencil and a calculator. Office hours are in the syllabus. \
fprintf('done!!\n')

%[appendix]{"version":"1.0"}
%---
%[metadata:view]
%   data: {"layout":"inline","rightPanelPercent":40}
%---
