%[text] # Homework 4.0 - Importing data, histograms, logarithms and trigonometry
%[text] Real data do not arrive typed into a script. They come in files: spreadsheets saved as CSV, plain text from an instrument, MAT files from another MATLAB user. This homework reads all three kinds, looks at how the values are spread out, and then uses logarithms and trigonometric functions to turn the raw numbers into the quantities a clinician actually uses: pH, decibels, half-lives and joint positions.
%[text] **Goal:** read `.csv`, `.txt` and `.mat` files, deal with missing values (`NaN`, `isnan`, `'omitnan'`), draw and describe a histogram, and use `log`, `log10`, `log2`, `exp`, `semilogy`, `sind`/`cosd`, `deg2rad` and `atan2` on biomedical data; and solve linear systems: the determinant and inverse of a 2-by-2 by hand, singular matrices, back substitution, `rref` and `A\b`.
%[text] **Accompaniment:** Lecture 4.1 (plots, data files, logs and trig, vectors and matrices), which runs over both class days this week. Everything you need to read is in this file.
%[text] **How to work:** each section has a short explanation and an example to run, followed by questions. Click inside a section and press **Ctrl+Enter** (**Cmd+Enter** on a Mac) to run only that section. Replace every `NaN` with your own code and type written answers between the quotes `""`. Where a question says "predict", write your prediction **before** you run the section or read on. This is a week-long assignment, so do a few sections at a time.
%[text] Remember to save your progress as you go!
% Ignore this: it is just code that sets up MATLAB for your homework. Run it every time you start working on your homework.
clear; close all; clc;
course_setup;   % finds your course folder and sets MATLAB up
%%
%[text] ## A. Importing data files
%[text]
%[text] In Homework 3 you saved your own variables with `save` and read them back with `load`. Files made by other people and other programs need a few more tools. Which one to use depends on what is inside the file.
%[text] - **MAT file** (`.mat`): MATLAB's own format. It stores variables **with their names**. `load(file)` puts them in the Workspace under those names. `s = load(file)` puts them inside a struct instead, and `s.name` picks one out.
%[text] - **Plain text of numbers** (`.txt`): rows of numbers separated by spaces or commas. `m = load(file)` reads them into a matrix. The file has no variable names, so you choose one. Lines that start with `%` are skipped, so a file can describe its columns in a comment line.
%[text] - **CSV with a header line** (`.csv`): a spreadsheet saved as text. The first line holds the column names. `readtable(file)` keeps the names and gives a **table**: `T.age_yr` is the column called `age_yr`, and `height(T)` and `width(T)` count the rows and columns. `readmatrix(file)` gives a plain matrix of the numbers and drops the names. \
%[text] (`importdata(file)` is an older function that guesses the format for you. It works, but it is harder to predict what it returns, so this course uses the three above.)
%[text] The data for this week are in the course's `data/HW4` folder. Build each path with `fullfile`, as in Homework 3.
%[text] ### Example
%[text] The file `sbp.txt` in `data/HW4` holds systolic pressures (the same file as in Homework 3.0). It holds only numbers, so `load` can read it.
sbp_example = load(fullfile('data', 'HW4', 'sbp.txt'));
size(sbp_example)
first_three = sbp_example(1:3)'
%%
%[text] # Your turn
%[text] **A1.** `hw4_labs.csv` holds the age (years), fasting blood glucose (mg/dL) and blood hydrogen-ion concentration (nmol/L) of a group of clinic patients. Read it into a table called `labs` with `readtable`, then store its number of rows (patients) and columns.
labs_file = fullfile('data', 'HW4', 'hw4_labs.csv');
labs = NaN
labs_rows = NaN
labs_cols = NaN
%%
%[text] **A2.** Read the same file with `readmatrix` into `labs_numbers`, and store the first row of the matrix in `first_row`. Then open `hw4_labs.csv` in the Editor (double-click it in the Current Folder) and compare. What happened to the first line of the file?
labs_numbers = NaN;
first_row = NaN
A2 = "";
%%
%[text] **A3.** `hw4_pk.txt` holds the concentration of a drug in the blood (mg/L) at several times (hours) after one injection: time in the first column, concentration in the second. Read it with `load`, then split it into `pk_time` and `pk_conc`. Store how many samples were taken and the highest concentration.
pk_file = fullfile('data', 'HW4', 'hw4_pk.txt');
pk = NaN;
pk_time = NaN;
pk_conc = NaN;
pk_samples = NaN
pk_peak = NaN
%%
%[text] **A4.** `hw4_gait.mat` holds one stride of a walking patient, recorded by a motion-capture system: time `t_s` (seconds) and the hip and knee flexion angles `hip_deg` and `knee_deg` (degrees). Load it, then store the largest knee angle.
gait_file = fullfile('data', 'HW4', 'hw4_gait.mat');
% A4: write your load statement below this line

knee_max = NaN
%%
%[text] **A5.** For the `.txt` file you had to choose names for the columns yourself, but the `.mat` file gave you `knee_deg` without asking. Why the difference?
A5 = "";
%%
%[text] ### Missing values
%[text] Real data have gaps: a sample that was never taken, a monitor that was unplugged. In a CSV file a missing value is usually an **empty field**, two commas with nothing between them (`304,77,`). `readtable` and `readmatrix` turn every empty field into `NaN` ("not a number"), so the column stays numeric and the gap is still marked.
%[text] - `isnan(x)` gives a logical array: 1 where `x` is `NaN`, 0 elsewhere. `nnz(isnan(x))` or `sum(isnan(x))` counts the missing values.
%[text] - Any arithmetic with `NaN` gives `NaN`, so `mean(x)` is `NaN` as soon as one value is missing. `mean(x, 'omitnan')` skips the missing values. `median`, `std`, `sum`, `max` and `min` take `'omitnan'` too.
%[text] - `x(~isnan(x))` keeps only the values that are present (logical indexing, as in Homework 3).
%[text] - `x == NaN` does **not** work: `NaN` is not equal to anything, not even to itself. Always use `isnan`. \
%[text] ### Example
bp_example = [118 NaN 131 125 NaN];
missing_mask = isnan(bp_example)
mean_with_gap = mean(bp_example)
mean_without_gap = mean(bp_example, 'omitnan')
%%
%[text] # Your turn
%[text] **A6.** `hw4_vitals.csv` holds the heart rate and fasting glucose of 40 ward patients, but some measurements are missing (open the file and look for empty fields). Read it with `readtable` into `vitals`, then count how many glucose values are missing.
vitals = NaN;
n_missing_glucose = NaN
%%
%[text] **A7.** Store the glucose values that are present in `glucose_present` (a vector without any `NaN`), and the mean glucose of the patients who have a value. Check that `mean(vitals.glucose_mgdL)` on its own gives `NaN`.
glucose_present = NaN;
glucose_mean_present = NaN
%%
%[text] ## B. Distributions and histograms
%[text]
%[text] A plot of one variable against another shows a relationship. To see how a **single** variable is spread out, its **distribution**, use a histogram: the range of values is cut into **bins**, and the height of each bar is the number of values that fall in that bin.
%[text] - `histogram(x)` lets MATLAB choose the bins. `histogram(x, 20)` asks for 20 bins. `histogram(x, 'BinWidth', 5)` makes every bin 5 units wide.
%[text] - `histcounts(x, edges)` gives the counts as numbers instead of a picture. `histcounts(x, [0 10 20 50])` counts the values in 0 to 10, 10 to 20 and 20 to 50. Each bin includes its left edge, and the last bin also includes its right edge.
%[text] - `mean`, `median` and `std` (standard deviation) summarize the distribution. `xline(value)` draws a vertical line on the plot, so you can mark them: `xline(mean(x), 'r-', 'mean')`. \
%[text] A **symmetric** distribution has its mean and median close together. A distribution with a long tail to the right is **right-skewed**: the few very large values pull the mean up, but barely move the median.
%[text] ### Example
clf
histogram(sbp_example, 'BinWidth', 5)
xline(mean(sbp_example), 'r-', 'mean', 'LineWidth', 2)
title('Systolic pressure, sbp.txt')
xlabel('Systolic pressure (mmHg)')
ylabel('Number of patients')
%%
%[text] # Your turn
%[text] The line below reads the lab data again, so that this section works on its own.
labs = readtable(fullfile('data', 'HW4', 'hw4_labs.csv'));
%[text] **B1.** Plot glucose against age as markers with no line. Add a title and label both axes with units. The last line looks for one plotted line, a title and two axis labels, so you want four 1s.
clf
% B1: write your plot commands below this line

ax = gca;
b1_line_title_x_y = [numel(findobj(ax, 'Type', 'line')) == 1, ~isempty(ax.Title.String), ~isempty(ax.XLabel.String), ~isempty(ax.YLabel.String)]
%%
%[text] **B2.** Draw a histogram of the glucose values with a bin width of **10** mg/dL, a title and both axis labels. The last line prints the bin width it finds.
clf
% B2: write your histogram commands below this line

h_found = findobj(gca, 'Type', 'histogram');
b2_bin_width = sum(arrayfun(@(h) h.BinWidth, h_found))
%%
%[text] **B3.** Calculate the mean, median and standard deviation of the glucose values. Then add the mean and the median to your histogram from B2 as two vertical lines, with labels. The last line counts the vertical lines and should print 2.
glucose_mean = NaN
glucose_median = NaN
glucose_std = NaN
% B3: write your two xline commands below this line

b3_lines = numel(findobj(gca, 'Type', 'constantline'))
%%
%[text] **B4.** Is the glucose distribution symmetric or skewed? Use your histogram and the mean and median to explain.
B4 = "";
%%
%[text] **B5.** Fasting glucose below 100 mg/dL is normal, 100 to 125 is prediabetes and 126 or above is diabetes. Use `histcounts` with the edges `[70 100 126 400]` to count the patients in each group. You should get three numbers that add up to the number of patients.
glucose_groups = NaN
%%
%[text] ## C. Logarithms and exponentials
%[text]
%[text] A logarithm answers the question "what power?". log10(1000) is 3 because 10^3 is 1000. MATLAB has three:
%[text] - `log(x)`: the **natural** log, base e. It undoes `exp`: `log(exp(2))` is 2. (Careful: in MATLAB `log` is **not** base 10.)
%[text] - `log10(x)`: base 10. `log2(x)`: base 2. \
%[text] Biomedical engineering uses logarithms whenever values span many powers of ten:
%[text] - **pH** = -log10 of the hydrogen-ion concentration in **mol/L**. 1 nmol/L is 1e-9 mol/L.
%[text] - **Decibels** compare a quantity with a reference. For power or intensity, dB = 10 log10(P/P0). For an amplitude, such as a voltage or a pressure, dB = 20 log10(A/A0), because power goes as amplitude squared.
%[text] - **Exponential decay**, such as a drug being cleared, C = C0 e^(-kt). Taking the log gives log(C) = log(C0) - kt: a straight line with slope -k. The **half-life** is log(2)/k. \
%[text] `semilogy(x, y)` plots like `plot` but with a logarithmic y axis, so exponential decay appears as a straight line. `semilogx` makes the x axis logarithmic and `loglog` both.
%[text] ### Example
ph_water = -log10(1e-7)
undo = log(exp(2))
t_ex = 0:0.5:10;
clf
semilogy(t_ex, 100 * exp(-0.5 * t_ex), 'b-o')
xlabel('Time (h)')
ylabel('Concentration (mg/L), log scale')
%%
%[text] # Your turn
%[text] **C1.** Calculate the blood pH of every patient from `labs.h_nM` (remember to convert nmol/L to mol/L). Then count how many patients are acidotic (pH below 7.35).
ph = NaN
n_acidotic = NaN
%%
%[text] **C2.** Predict: if the hydrogen-ion concentration **doubles**, by how much does the pH fall? Then calculate it exactly with `log10`.
C2_prediction = NaN;
ph_fall = NaN
%%
%[text] **Thread (drug dosing):** in Homework 3.1 you plotted C(t) on ordinary axes, where it curves down. On a log axis the same exponential decay is a straight line, and its slope gives the elimination rate (C4).
%[text] **C3.** Load the drug data from A3 again (the lines are given) and plot concentration against time with `semilogy`, as markers joined by a line, with a title and axis labels. The last line prints the y-axis scale and should print `log`.
pk = load(fullfile('data', 'HW4', 'hw4_pk.txt'));
pk_time = pk(:, 1);
pk_conc = pk(:, 2);
clf
% C3: write your semilogy commands below this line

c3_yscale = string(get(gca, 'YScale'))
%%
%[text] **C4.** The points in C3 fall on a straight line, so the decay is exponential. Fit a straight line to `log(pk_conc)` against `pk_time` with `polyfit` (Homework 3). The slope is -k. Store the elimination rate constant `k_elim` (per hour, a positive number) and the half-life in hours.
p_pk = NaN;
k_elim = NaN
half_life_hr = NaN
%%
%[text] **C5.** The threshold of hearing is I0 = 1e-12 W/m^2. Convert the sound intensities below (a whisper, a conversation and an MRI scanner) to decibels.
intensity = [1e-10 1e-6 0.3];
sound_dB = NaN
%%
%[text] **C6.** An ECG amplifier turns a 1.5 mV heart signal into a 1.2 V output. What is its gain in dB? (Voltage is an amplitude. Watch the units.)
gain_dB = NaN
%%
%[text] **C7.** A culture of 500 bacteria doubles every 20 minutes. How many doublings does it take to reach one million, and how many minutes is that? (`log2` counts doublings.)
doublings = NaN
minutes_to_million = NaN
%%
%[text] ## D. Trigonometric functions and angles
%[text]
%[text] Homework 2 introduced the two families of trigonometric functions:
%[text] - `sin`, `cos`, `tan` take angles in **radians**. `sind`, `cosd`, `tand` take **degrees**.
%[text] - `deg2rad` and `rad2deg` convert. A full turn is 360 degrees or 2 pi radians.
%[text] - The inverse functions go the other way, from a ratio back to an angle: `asin`, `acos`, `atan` give radians, and `asind`, `acosd`, `atand` give degrees. \
%[text] Joint angles from motion capture are almost always in degrees, while formulas from calculus and physics expect radians. Mixing them up gives no error message, only wrong numbers.
%[text] `atan(y/x)` only knows the ratio y/x, so it cannot tell (1, 1) from (-1, -1): both give 45 degrees. `atan2(y, x)` takes the two parts separately and returns the angle in the correct quarter of the circle, from -pi to pi. `atan2d(y, x)` does the same in degrees.
%[text] ### Example
in_radians = sin(30)
in_degrees = sind(30)
quarter_turn = deg2rad(90)
same_ratio = [atand(1/1), atand(-1/-1)]
both_parts = [atan2d(1, 1), atan2d(-1, -1)]
%%
%[text] # Your turn
%[text] The line below loads the gait data again.
load(fullfile('data', 'HW4', 'hw4_gait.mat'));
%[text] **D1.** Convert the knee angles to radians, and store the largest one.
knee_rad = NaN;
knee_max_rad = NaN
%%
%[text] **D2.** A student types `cos(60)` for an angle of 60 degrees. Predict roughly what they expected to get, then compute what MATLAB actually gives and what they should have typed.
D2_prediction = NaN;
what_they_got = NaN
what_they_wanted = NaN
%%
%[text] **D3.** Where is the ankle? Treat the leg as two straight segments: the thigh (0.45 m) and the shank (0.42 m). Measured from straight down, the thigh points at the hip angle and the shank at (hip angle - knee angle). With the hip at (0, 0), x forward and y up, the ankle is at
%[text] x = 0.45 sin(hip) + 0.42 sin(hip - knee),   y = -0.45 cos(hip) - 0.42 cos(hip - knee).
%[text] Calculate `ankle_x` and `ankle_y` for every sample (in metres; the angles are in degrees). Then plot `ankle_y` against `ankle_x` with `axis equal`, a title and labels. The shape is the path the ankle draws during one stride.
ankle_x = NaN;
ankle_y = NaN;
clf
% D3: write your plot commands below this line

ankle_lowest = min(ankle_y)
%%
%[text] **D4.** A marker on the knee is at (0.10, 0.48) m and a marker on the ankle is at (0.25, 0.10) m. The vector from the knee to the ankle has parts dx and dy. Calculate the angle of that vector in degrees, once with `atand(dy/dx)` and once with `atan2d(dy, dx)`.
dx = 0.25 - 0.10;
dy = 0.10 - 0.48;
angle_atan = NaN
angle_atan2 = NaN
%%
%[text] Now swap the markers (the vector from the ankle to the knee, so dx and dy both change sign). Which function still gives the right direction, and why?
D4 = "";
%%
%[text] ## E. Solving linear systems
%[text]
%[text] **Thread (linear systems):** in Homework 3.1 you solved a small system with `A\b`. This section looks inside: when does a system have exactly one answer, how do you find it by hand, and why is `A\b` the tool to use? The same 3-by-3 tracer system comes back in Homeworks 7, 8, 9 and 11, each time with a new skill.
%[text] **Determinant and inverse of a 2-by-2.** For M = \[a b; c d\]:
%[text] - det(M) = ad - bc.
%[text] - If det(M) is not 0, the inverse is inv(M) = (1/det(M)) \[d -b; -c a\]: swap the diagonal, change the sign of the other two, divide by the determinant. Check it: `M*inv(M)` is the identity `eye(2)`. \
%[text] In MATLAB, `det(M)` and `inv(M)` do the same for any square matrix.
%[text] **Singular matrices.** If det(M) = 0 the matrix has **no inverse**: it is **singular**. Then M\*x = c has either no solution or infinitely many, never exactly one. This happens when one row is a multiple of another (the second equation says nothing new). MATLAB warns `Matrix is singular to working precision` and returns `Inf` values.
%[text] **Why `A\b` and not `inv(A)*b`?** Both give x for A\*x = b, but `A\b` solves the system directly by elimination. `inv(A)*b` first computes the whole inverse (about three times the work) and then multiplies, which adds more round-off error. Use `A\b`; use `inv` only when you need the inverse matrix itself.
%[text] **Back substitution.** An **upper-triangular** system (only zeros below the diagonal) is easy by hand: the last equation has one unknown, so solve it first, put that value into the equation above, and work upward. Elimination (the method behind `A\b`) turns any system into this form first.
%[text] **`rref`.** `rref([A b])` does the whole elimination on the **augmented** matrix \[A b\] and returns its reduced row echelon form. When A is invertible, the left part becomes the identity and the last column **is** the solution.
%[text] ### Example
%[text] The shared tracer system. Three tissue compartments exchange a tracer; at steady state the concentrations x (mg/L) satisfy A\*x = b:
A = [ 4 -1 -1 ;
     -1  3 -1 ;
     -1 -1  5 ];
b = [30; 10; 40];
x_tracer = A\b
det_A = det(A)
M_ex = [2 1; 5 3];
inv_M_ex = inv(M_ex)
should_be_identity = M_ex * inv_M_ex
%%
%[text] # Your turn
%[text] **E1.** By hand, find the determinant and the inverse of K = \[4 3; 1 2\]. Type your numbers (not `det` or `inv`) in `det_K` and `inv_K`. The next line computes them with MATLAB so you can check.
K = [4 3; 1 2];
det_K = NaN
inv_K = NaN
matlab_says = {det(K), inv(K)}
%%
%[text] **E2.** Two infusion pumps deliver the same two drugs, and pump 2 always runs at exactly half the rates of pump 1, so S = \[2 4; 1 2\]. Run `det(S)` and `inv(S)` in the Command Window. What do you get, and what does it tell you about solving S\*x = c?
S = [2 4; 1 2];
E2 = "";
%%
%[text] **E3.** By hand, solve the upper-triangular system below with back substitution (last row first). Type the solution as a **column** in `x_back`, then check it with `U\c`.
%[text] 2x1 + x2 - x3 = 3,   3x2 + 2x3 = 13,   4x3 = 8
U = [2 1 -1; 0 3 2; 0 0 4];
c = [3; 13; 8];
x_back = NaN
%%
%[text] **E4.** Solve the tracer system from the example a second way: compute `rref([A b])`, and store its last column (the solution) in `x_rref`. It should match `x_tracer`.
x_rref = NaN
%%
%[text] **E5.** A classmate solves every system with `x = inv(A)*b`. Give two reasons to use `A\b` instead.
E5 = "";
%%
%[text] ## F. Wrap up
%[text] **F1.** What was the most confusing part of this homework?
F1 = "";
%[text] **F2.** About how many minutes did it take you in total?
minutes_spent = NaN;
%%
%[text] ## Check and submit
%[text] Press **Run** to run the whole file from top to bottom. The line below checks your answers and lists each one as correct, wrong or blank.
%[text] A few seconds after the run finishes, a PDF of it is saved in this week's homework folder, next to this file. Watch the Command Window for the "Saved" message. Fix what is wrong and press **Run** again as often as you like. Every run saves a new PDF, and each PDF ends with the history of all your runs. Upload the newest PDF to Canvas.
%[text] **Grading:** 80% for completion (a full, honest attempt at every question) and 20% for correctness.
check_HW4_0
fprintf('done!!\n')

%[appendix]{"version":"1.0"}
%---
%[metadata:view]
%   data: {"layout":"inline","rightPanelPercent":40}
%---
