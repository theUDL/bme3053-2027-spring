%[text] # Homework 6.1 - Algorithms, bisection and writing your own functions
%[text] Last week you wrote loops inside scripts. This week you first plan an algorithm on paper (pseudocode and a flowchart), then code it, and then wrap it in your own **function** so that you can reuse it on any equation you like. The algorithm is the bisection method from Lecture 5.1, and later Newton-Raphson from Week 6.
%[text] **Goal:** write pseudocode and a flowchart for an algorithm, code bisection with a tolerance, write function files with inputs and outputs, pass a function handle (`@`) to your own function, return grouped results in a struct, add help text to your functions, put a local function inside a function file, explain what **scope** means, finish and save a figure (axis limits, grid, a marked and labeled point, `exportgraphics`), and, as a warm-up from Week 4, print results neatly with `fprintf` and `sprintf`.
%[text] **Accompaniment:** Lecture 7.1 (Pseudocode and Flowcharting: Bisection) and Lecture 7.2 (Writing Functions 1). The Chapter 3 exercises are a separate assignment (HW6.0). Everything you need to read is in this file.
%[text] **How to work:** each section has a short explanation and an example to run, followed by questions. Click inside a section and press **Ctrl+Enter** (**Cmd+Enter** on a Mac) to run only that section. Replace every `NaN` with your own code and type written answers between the quotes `""`. Where a question says "predict", write your prediction **before** you run the section or read on. This is a week-long assignment, so do a few sections at a time.
%[text] Remember to save your progress as you go!
% Ignore this: it is just code that sets up MATLAB for your homework. Run it every time you start working on your homework.
clear; close all; clc;
course_setup;   % finds your course folder and sets MATLAB up
%%
%[text] ## A. Algorithms: pseudocode and flowcharts
%[text]
%[text] An **algorithm** is a recipe: the exact steps a computer must follow to turn the inputs into the outputs. Before you write code, plan the algorithm in two ways:
%[text] - **Pseudocode** is a numbered list of steps written in plain English mixed with programming ideas (if, repeat while, set, output). It must not use the syntax of one language, so anyone could code it in MATLAB, Python or C.
%[text] - A **flowchart** draws the same steps as boxes joined by arrows, so you can see the branches and the loops. \
%[text] The flowchart symbols you need:
%[text] - **1. Terminal** (oval or rounded box): Start and End.
%[text] - **2. Input/Output** (parallelogram): read inputs, display or output results.
%[text] - **3. Process** (rectangle): a calculation or an assignment, such as `n = n + 1`.
%[text] - **4. Decision** (diamond): a yes/no question. Two arrows leave it, labeled Yes and No.
%[text] - **Flowline** (arrow): shows which step comes next. An arrow that goes back up to an earlier decision is a **loop**. \
%[text] ### Example
%[text] The BMI example from Lecture 7.1. The pseudocode:
%[text] 1. Input the weight W (lb) and the height H (in).
%[text] 2. Calculate BMI = 703 W / H², rounded to a whole number.
%[text] 3. If 19 ≤ BMI ≤ 25, output "healthy weight"; otherwise output "unhealthy weight".
%[text] 4. End. \
%[text] In the flowchart, step 1 is a parallelogram, step 2 a rectangle, the "If" in step 3 a diamond with a Yes arrow and a No arrow, each going to its own output parallelogram, and step 4 an oval. The code follows the pseudocode line by line (fixed inputs instead of `input`, so that the file runs on its own):
W = 150;      % weight (lb)
H = 66;       % height (in)
bmi = round(703 * W / H^2)
if bmi >= 19 && bmi <= 25
    disp('Healthy weight')
else
    disp('Unhealthy weight')
end
%%
%[text] # Your turn
%[text] **A1.** Here are four steps of the bisection flowchart. Give the number of the symbol (1 to 4, from the list above) that each one needs, in this order:
%[text] - (a) Is the approximate error smaller than the tolerance?
%[text] - (b) xm = (xl + xu) / 2
%[text] - (c) Display the root and the number of iterations
%[text] - (d) End \
A1_symbols = [NaN NaN NaN NaN];
%%
%[text] **A2.** Write the **pseudocode** for the bisection method. Your algorithm must:
%[text] - take as inputs the function f, the two guesses xl and xu, a tolerance es (an approximate relative error in percent) and a maximum number of iterations,
%[text] - stop with a message if f(xl) and f(xu) have the same sign,
%[text] - repeat the bisection step until the approximate relative error is below the tolerance **or** the maximum number of iterations is reached,
%[text] - output the root and the number of iterations. \
%[text] Remember from Lecture 5.1: the midpoint is xm = (xl + xu)/2; if f(xl)·f(xm) < 0 the root is between xl and xm, so the new xu is xm; if f(xl)·f(xm) > 0 the new xl is xm; the approximate relative error is |εa| = |(new xm − old xm) / new xm| × 100 %.
%[text] Write one numbered step per string, as many as you need, for example `A2 = ["1. Input ..."; "2. If ..."; "3. ..."];`
A2 = "";
%%
%[text] **A3.** Draw the **flowchart** for your pseudocode. Use the symbols above, label every arrow that leaves a diamond with Yes or No, and show the loop as an arrow back to the decision that tests the error. You may draw it on paper, on a tablet or in PowerPoint.
%[text] - Save a picture of it in this week's folder, `assignments/HW6`, with the name `hw6_flowchart.png` (or `.jpg`). The section below shows it, so it appears in your PDF. Upload the picture to Canvas as well.
%[text] - Then, in `A3`, describe the flowchart box by box, from Start to End: the symbol and what it says, for example `"Oval: Start. Parallelogram: input f, xl, xu ... Diamond: ..."`. (If you cannot make a picture, the description alone is your flowchart.) \
%[text] The checker only reads your A3 description; the instructor grades the flowchart itself from the picture you upload to Canvas.
A3 = "";
flowchart_found = false;
for flowchart_name = ["hw6_flowchart.png", "hw6_flowchart.jpg"]
    flowchart_file = fullfile('assignments', 'HW6', flowchart_name);
    if isfile(flowchart_file)
        flowchart_found = true;
        figure; imshow(imread(flowchart_file)); title('My bisection flowchart')
        break
    end
end
flowchart_found
%%
%[text] **A4.** Trace your algorithm by hand before you code it. Oxygen binds to hemoglobin following the **Hill equation**: the fraction of hemoglobin that is saturated at an oxygen partial pressure p (mmHg) is
%[text] S(p) = p^n / (p^n + P50^n), with n = 2.7 and P50 = 26.8 mmHg.
%[text] At what p is the blood 90 % saturated? That is the root of f(p) = S(p) − 0.9. Start with xl = 20 and xu = 100 mmHg (f(20) < 0 and f(100) > 0). Run **three** iterations by hand (use MATLAB only as a calculator, for example `S(60)` after you run the first two lines below).
%[text] Give the three midpoints in order, and the approximate relative error (%) at iterations 2 and 3, to two decimals.
S = @(p) p.^2.7 ./ (p.^2.7 + 26.8^2.7);     % saturation (fraction)
f_o2 = @(p) S(p) - 0.9;                     % its root is where S = 0.9
A4_xm = [NaN NaN NaN];
A4_ea = [NaN NaN];
%%
%[text] ## B. Coding bisection with a tolerance
%[text]
%[text] The bisection code from Lecture 5.1 ran a `for` loop **10 times**. Ten might be far too many for an easy problem or far too few for an accurate answer, and the code never told you how accurate the result was. A better loop keeps going **while** two things are true:
%[text] - the approximate relative error `ea` is still bigger than the tolerance `es`, and
%[text] - the number of iterations `n` is still smaller than the maximum `nmax`. The second test is a safety net: a loop that never meets its tolerance would otherwise run forever. \
%[text] Rules used in this homework, so that everybody counts the same way:
%[text] - `n` counts how many midpoints you have computed.
%[text] - Before the loop: `n = 0`, `ea = Inf` (so the loop starts) and `xm = xl` (so there is an "old" midpoint).
%[text] - The error can only be calculated from the **second** iteration on, because the first midpoint has nothing to compare with. On the first iteration `ea` stays `Inf`.
%[text] - If f(xm) is exactly 0 you have landed on the root: set `ea = 0` so that the loop stops. \
%[text] Writing a function as a handle, `f = @(x) ...`, means the formula is written once and used as `f(xl)`, `f(xm)`. The old code typed the formula four times.
%[text] ### Example
%[text] The lecture's example, f(x) = 0.5 − sin(x) − x², between 0 and 1, to 0.01 %.
f = @(x) 0.5 - sin(x) - x.^2;
xl = 0;  xu = 1;            % the bracket
es = 0.01;                  % tolerance: approximate relative error in percent
nmax = 50;                  % maximum number of iterations
if f(xl) * f(xu) > 0
    error('f(xl) and f(xu) must have opposite signs')
end
n = 0;  ea = Inf;  xm = xl;
while ea > es && n < nmax
    xm_old = xm;
    xm = (xl + xu) / 2;
    n = n + 1;
    if n > 1
        ea = abs((xm - xm_old) / xm) * 100;
    end
    if f(xl) * f(xm) < 0
        xu = xm;
    elseif f(xl) * f(xm) > 0
        xl = xm;
    else
        ea = 0;             % f(xm) is exactly 0
    end
end
fprintf('root = %.6f after %d iterations (ea = %.3g %%)\n', xm, n, ea)
%%
%[text] # Your turn
%[text] **B1.** Use the same algorithm to find the oxygen pressure at which blood is 90 % saturated (the problem you traced in A4). Copy the example's loop below the comment and change what needs to change. Use the bracket, tolerance and maximum given here. Then put the root and the number of iterations into the two answer variables.
f_o2 = @(p) p.^2.7 ./ (p.^2.7 + 26.8^2.7) - 0.9;   % the same f(p) as in A4
xl = 20;  xu = 100;
es = 0.01;
nmax = 100;
% B1: edit the code between these lines (use as many lines as you need)
% ------------------------------------------- %

% ------------------------------------------- %
root_B1 = NaN       % the root (mmHg)
iters_B1 = NaN      % the number of iterations
%%
%[text] **B2.** Check your answer with the built-in `fzero` from Lecture 5.1, using the same bracket `[20 100]`.
root_fzero_B2 = NaN
%%
%[text] **B3.** Predict: if the tolerance were 10 times smaller (0.001 % instead of 0.01 %), about how many **more** iterations would bisection need? (Hint: every iteration halves the bracket.) You can check by changing `es` in B1 and running it again, but put it back to 0.01 afterwards.
B3_prediction = NaN;
%%
%[text] **B4.** The loop has two stopping tests. Why does it need `n < nmax` when it already stops once `ea` is below the tolerance?
B4 = "";
%%
%[text] **B5.** A classmate tries the bracket \[70, 100\]. Write the test from the start of the example (is f(xl)·f(xu) < 0?) for this bracket. It gives `true` (1) or `false` (0).
B5_sign_change = NaN
%%
%[text] **B6.** Bisection has one big advantage: you can work out in advance how many iterations it needs. After n iterations the bracket is (xu − xl)/2ⁿ wide, so the root is known to within that width. Starting with \[20, 100\], what is the smallest n that makes the bracket narrower than 0.01 mmHg? Calculate it with `log2` and `ceil`.
B6_n = NaN
%%
%[text] ### Watching the bracket shrink: animating a loop
%[text] A loop normally runs too fast to see what it does. You can turn it into an animation by redrawing the figure on every pass:
%[text] - At the top of each pass, `clf` clears the figure, then you plot the current state (here: the function, the two ends of the bracket and the midpoint).
%[text] - `drawnow` at the end of the pass tells MATLAB to show the figure **now**. Without it MATLAB is free to wait until the whole loop has finished and show only the last picture.
%[text] - `pause(0.3)` waits 0.3 seconds, so that each frame stays on the screen long enough to see. It is optional: leave it out (or use `pause(0)`) when you only want the result.
%[text] - `xline(a)` draws a vertical line at x = a across the whole axes, which is an easy way to show an end of the bracket. \
%[text] The animation is only for your eyes. The numbers are what you keep: a loop like this can still store a value on every pass in a vector that you **preallocate** before the loop (for example `zeros(1, 8)`), exactly like any other loop.
%[text] ### Example
%[text] Eight bisection steps on the lecture's f(x) = 0.5 − sin(x) − x² in \[0, 1\]. Run the section and watch the two dashed lines close in on the root.
f_anim = @(x) 0.5 - sin(x) - x.^2;
a = 0;  b = 1;
for k = 1:8
    mid = (a + b) / 2;
    clf
    fplot(f_anim, [0 1])
    hold on
    yline(0, 'k:')
    xline(a, 'b--');  xline(b, 'r--')
    plot(mid, f_anim(mid), 'ko', 'MarkerFaceColor', 'k')
    hold off
    title(sprintf('Iteration %d: bracket [%.4f, %.4f]', k, a, b))
    drawnow
    pause(0.3)                      % optional: slows the animation down
    if f_anim(a) * f_anim(mid) < 0
        b = mid;
    else
        a = mid;
    end
end
%%
%[text] **B7.** Animate bisection on the oxygen problem: f\_o2 in \[20, 100\] mmHg, for exactly **12** iterations with a `for` loop. Copy the example and change what needs to change (plot f\_o2 from 20 to 100). Before the loop, replace the placeholder line by a preallocated vector of 12 zeros called `width_B7`. Inside the loop, **after** you have moved `a` or `b`, store the new bracket width `b - a` in `width_B7(k)`. Each value should be half of the one before it.
f_o2 = @(p) p.^2.7 ./ (p.^2.7 + 26.8^2.7) - 0.9;
width_B7 = NaN(1, 12);      % B7: replace this line (preallocate), then write your animated loop below
% B7: edit the code between these lines (use as many lines as you need)
% ------------------------------------------- %

% ------------------------------------------- %
width_B7
%%
%[text] ## C. Your first function file
%[text]
%[text] Every time you used B1 for a new equation you had to copy the loop and change the names inside it. A **function** packages code so that you can reuse it without copying: you give it inputs, it does the work, and it hands back outputs. `sqrt`, `mean` and `fzero` are functions. Now you write your own.
%[text] A function lives in its own file. The first line says what goes in and what comes out:
%[text] `function map = hw6_map(systolic, diastolic)`
%[text] - `function` is the keyword. `map` is the **output argument**. `hw6_map` is the name. `systolic` and `diastolic` are the **input arguments**.
%[text] - The file must be called **the same as the function**: `hw6_map.m`. Same naming rules as a script.
%[text] - The comment lines right under the first line are the help text: `help hw6_map` prints them.
%[text] - Before the function ends, it **must** give the output variable a value. The last line is `end`.
%[text] - Several outputs go in square brackets: `function [root, iters] = name(...)`. The caller collects them the same way: `[r, k] = name(...)`. \
%[text] A function is called by its name with inputs in parentheses, `m = hw6_map(120, 80)`, from the Command Window, a script, or another function. Unlike a script, it does **not** share the Workspace (more on that below).
%[text] # Your turn
%[text] **C1.** Make your first function. The mean arterial pressure (MAP) is the diastolic pressure plus one third of the pulse pressure (systolic − diastolic).
%[text] - On the **Home** tab click **New**, then **Function** (or **New Script** and type everything yourself). Save it in this week's folder, `assignments/HW6`, as `hw6_map.m`.
%[text] - Make the file contain exactly these lines, and save it: \
%[text] `function map = hw6_map(systolic, diastolic)`
%[text] `% HW6_MAP  mean arterial pressure (mmHg) from systolic and diastolic pressure (mmHg)`
%[text] `%   map = hw6_map(systolic, diastolic)`
%[text] `pulse_pressure = systolic - diastolic;`
%[text] `map = diastolic + pulse_pressure / 3;`
%[text] `end`
%[text] - Below, replace the first `NaN` with a call to your function for a patient at 120/80 mmHg, and the second with **one** call for three patients at once: systolic `[120 140 100]` and diastolic `[80 90 60]`. \
rehash          % makes MATLAB notice files you have just saved
map_C1 = NaN
map_C1_three = NaN
%%
%[text] ### Functions have their own workspace: scope
%[text] When a function runs, MATLAB gives it a brand new, empty workspace of its own. Only the input values are copied in. Every variable the function makes there (such as `pulse_pressure`) is **local**: it exists only while the function runs and disappears when it ends. Only the outputs come back to the caller. In the same way, the function cannot see the caller's variables: if it needs a value, that value must be an input.
%[text] The **scope** of a variable is the part of the program where it can be seen. A variable in the Command Window and a variable with the same name inside a function are two different variables.
%[text] Compare this with Homework 4: a script **shares** the Workspace, so `hw4_drip` left `given_ml` behind.
%[text] **C2.** The section below first removes any `pulse_pressure` from the Workspace and makes a Workspace variable called `systolic` with the value 200. Replace `NaN` with a call to `hw6_map` for a patient at 130/85 mmHg. Predict first: after the call, will `pulse_pressure` exist in the Workspace (1) or not (0)?
C2_prediction = NaN;
clear pulse_pressure
systolic = 200;
map_C2 = NaN
pulse_pressure_exists = exist('pulse_pressure', 'var')      % 1 if it is in the Workspace, 0 if not
%%
%[text] **C3.** Explain both results: why is `pulse_pressure` not in the Workspace, and why did `systolic = 200` in the Workspace not change the answer of `hw6_map(130, 85)`?
C3 = "";
%%
%[text] **C4.** Is `hw4_drip.m` from Homework 4 a script or a function?
C4 = "";
%%
%[text] **C5.** A classmate wrote this function in `hw6_bmi.m`:
%[text] `function bmi = hw6_bmi(weight_kg, height_m)`
%[text] `BMI = weight_kg / height_m^2;`
%[text] `end`
%[text] Calling `b = hw6_bmi(70, 1.75)` gives the error *Output argument "bmi" (and possibly others) not assigned a value*. What is wrong, and how do you fix it? (You do not need to make this file.)
C5 = "";
%%
%[text] ## D. Function handles: passing a function to a function
%[text]
%[text] In Lecture 5.1 you met `f = @(x) 0.5 - sin(x) - x.^2`. The `@` makes a **function handle**: a variable whose value is a function. Two kinds:
%[text] - An **anonymous function** is written right there on one line: `@(inputs) expression`. It needs no file.
%[text] - A handle to a function **file**: `h = @hw6_map` makes `h(120, 80)` call `hw6_map(120, 80)`. \
%[text] Because a handle is just a value, you can pass it into another function. That is how `fzero(f, [0 1])` and `fplot(f, [0 1])` work: you hand them the function, and they call it as often as they need. In section E your own function will take a handle the same way.
%[text] One scope rule for anonymous functions: when the handle is **created**, it takes a copy of every Workspace variable its expression uses (other than its inputs). Changing those variables later does **not** change the handle. To use new values, make the handle again.
%[text] ### Example
n_hill = 2.7;           % Hill coefficient
P50 = 26.8;             % pressure at 50 % saturation (mmHg)
sat = @(p) p.^n_hill ./ (p.^n_hill + P50^n_hill);
sat_at_P50 = sat(26.8)
clf
fplot(sat, [0 120])
xlabel('Oxygen partial pressure (mmHg)')
ylabel('Hemoglobin saturation (fraction)')
title('Oxygen dissociation curve (Hill equation)')
%%
%[text] # Your turn
%[text] **D1.** In some conditions (fever, acidosis) P50 rises to about 40 mmHg. The line below changes `P50` but does not make `sat` again. Predict what `sat(26.8)` gives now, then replace `NaN` with `sat(26.8)` to check.
P50 = 40;
D1_prediction = NaN;
D1_value = NaN
%%
%[text] **D2.** Explain the result of D1.
D2 = "";
%%
%[text] **Thread (drug dosing):** the tablet model you solved with a Newton loop in Homework 5.1 (same model, different patient). As a function handle it can be passed to `fzero` and, in sections E and F, to your own bisection and Newton functions.
%[text] **D3.** After a tablet is swallowed, the drug concentration in the blood (mg/L) at t hours is C(t) = 10 (e^(−0.15 t) − e^(−1.2 t)). Replace the placeholder with an anonymous function `conc` for C(t). Use `.*` and `exp`, so that it works for a whole vector of times.
conc = @(t) NaN * t;      % D3: replace this with your anonymous function
conc_at_4 = conc(4)
%%
%[text] **D4.** Make a handle to your **file** function `hw6_map` and use the handle (not the name) to get the MAP for 110/70 mmHg.
map_handle = NaN;
D4_map = NaN
%%
%[text] **D5.** The drug in D3 works while its concentration is above 2 mg/L. The concentration peaks at about 2 hours and then falls. Pass a handle to `fzero` to find when, **after** the peak, the concentration falls back to 2 mg/L. Use the bracket `[2 48]` hours. (The function whose root you want is C(t) − 2.)
t_low_D5 = NaN
%%
%[text] ## E. A bisection function
%[text]
%[text] Now put Section B's loop into a function that takes the equation as a handle. Then one function solves every equation.
%[text] A function with many outputs can return them separately, or it can group related results in a **structure** (struct). A struct is one variable with named **fields**, reached with a dot:
%[text] `hist.x = [60 80 70];   hist.err = [Inf 25 14.3];`
%[text] makes a struct `hist` with two fields. `hist.x(2)` is 80, and `numel(hist.err)` is 3. Fields can grow inside a loop just like any array: `hist.x(n) = xm;`. (Structs get a full lecture in Week 8. Here they just keep the history of an iteration together.)
%[text] **E1.** Write the function file `my_bisection.m` in `assignments/HW6`. Its first line must be
%[text] `function [root, iters, hist] = my_bisection(f, xl, xu, es, nmax)`
%[text] - `f` is a function handle; `xl`, `xu` the bracket; `es` the tolerance in percent; `nmax` the maximum number of iterations.
%[text] - Add help lines that say what each input and output is.
%[text] - If `f(xl)*f(xu) > 0`, stop with `error('my_bisection: f(xl) and f(xu) must have opposite signs.')`.
%[text] - Use the loop and the counting rules from Section B. Inside the loop, after each iteration, store the midpoint in `hist.x(n)` and the error in `hist.err(n)`. Start with `hist.x = []; hist.err = [];` before the loop.
%[text] - At the end set `root` to the last midpoint and `iters` to the number of iterations.
%[text] - Optional: if the caller leaves out `nmax`, use 100. Inside a function, `nargin` is the number of inputs the caller gave, so `if nargin < 5, nmax = 100; end`. \
%[text] The line below gives 2 once MATLAB can find your file.
rehash
bisection_found = exist('my_bisection', 'file')
%%
%[text] **E2.** Call your function on the oxygen problem from B1 (same handle, bracket \[20, 100\], `es` = 0.01, `nmax` = 100). Replace the line with the placeholders by one call that collects all three outputs, `[root_E2, iters_E2, hist_E2] = my_bisection(...)`. You should get the same root and number of iterations as in B1.
f_o2 = @(p) p.^2.7 ./ (p.^2.7 + 26.8^2.7) - 0.9;
root_E2 = NaN; iters_E2 = NaN; hist_E2 = struct('x', NaN, 'err', NaN);    % E2: replace this line
root_E2
iters_E2
%%
%[text] **E3.** Look inside the struct. The two lines below should show the number of midpoints stored and the last error, which must be below the tolerance.
hist_points = numel(hist_E2.x)
hist_last_err = hist_E2.err(end)
%%
%[text] **E4.** Now reuse the **same** function on a different problem: the drug from D3. Find the time after the peak at which the concentration falls to 2 mg/L. Write the handle for C(t) − 2 (you can build it from `conc`), then call `my_bisection` with the bracket \[2, 48\] hours, `es` = 0.001 and `nmax` = 100. Compare with D5.
root_E4 = NaN
iters_E4 = NaN
%%
%[text] **E5.** Plot how the error shrank in E2: `hist_E2.err` against the iteration number, with `semilogy` (a logarithmic y axis, which turns steady halving into a straight line). Use markers (`'o-'`), and label both axes and give it a title.
clf
% E5: edit the code between these lines (use as many lines as you need)
% ------------------------------------------- %

% ------------------------------------------- %
e5_lines = numel(findobj(gca, 'Type', 'line'))
%%
%[text] **E6.** Inside `my_bisection` the bracket ends `xl` and `xu` change on every iteration. The section below sets `xl = 20` in the Workspace and then calls the function, which moves its own `xl` to about 60. Predict the value of the Workspace `xl` after the call, then run the section.
E6_prediction = NaN;
xl = 20;  xu = 100;
if exist('my_bisection', 'file')
    [~, ~] = my_bisection(f_o2, xl, xu, 0.01, 100);
end
xl_after_call = xl
%%
%[text] **E7.** Explain E6 using the word **scope** (or local). Why is it a good thing that a function cannot change the caller's variables?
E7 = "";
%%
%[text] **E8.** Remove the `%` from the line below, run the section, read the message, then put the `%` back so that the file runs again. Why is stopping with an error better than letting bisection run on this bracket?
% my_bisection(f_o2, 70, 100, 0.01, 100)
E8 = "";
%%
%[text] ### Optional inputs with checks: `inputParser`
%[text] `my_bisection` needs its inputs in a fixed order, and it trusts them: a negative `es` or `nmax = 2.5` runs without a complaint. Lecture 7.2 showed a better way. `inputParser` lists every input, gives the optional ones a default, and checks each value before the function starts:
%[text] - `p = inputParser;` makes an empty parser.
%[text] - `addRequired(p, 'name', check)` adds an input the caller must give. `check` is a handle that returns true for a good value, for example `@isnumeric`.
%[text] - `addOptional(p, 'name', default, check)` adds an input the caller can leave out; then the default is used.
%[text] - `addParameter(p, 'Name', default, check)` adds a name-value pair, like `'LineWidth', 2` in `plot(x, y, 'LineWidth', 2)`.
%[text] - `parse(p, f, xl, xu, varargin{:})` checks every input. After it, `p.Results.name` holds each value. \
%[text] A bad value stops the function with a message that names the input, for example `The value of 'es' is invalid. It must satisfy the function: ...`.
%[text] # Your turn
%[text] **E9.** Write the function file `my_bisection_opt.m` in `assignments/HW6`. Its first line must be
%[text] `function [root, iters, hist] = my_bisection_opt(f, xl, xu, varargin)`
%[text] Use `inputParser` with:
%[text] - required inputs `f` (check: `@(v) isa(v, 'function_handle')`), `xl` and `xu` (check: `@isnumeric`);
%[text] - an optional `es`, default 0.01, which must be a number greater than 0;
%[text] - an optional `nmax`, default 100, which must be a whole number of at least 1 (hint: a whole number satisfies `v == round(v)`);
%[text] - a name-value parameter `'Verbose'`, default `false`, which must be true or false (check: `@islogical`). \
%[text] After `parse`, do not copy the loop: call your `my_bisection` with the parsed values to get `root`, `iters` and `hist`. If `Verbose` is true, also print one line per iteration with the iteration number, the midpoint and the error, for example with `fprintf('%2d  %10.6f  %10.4f\n', [1:iters; hist.x; hist.err])`. Add help lines, as in E1.
%[text] The line below gives 2 once MATLAB can find your file.
rehash
opt_found = exist('my_bisection_opt', 'file')
%%
%[text] **E10.** Call `my_bisection_opt` on the oxygen problem three ways:
%[text] (a) with only the handle and the bracket \[20, 100\], so that both defaults are used. You should get the same root and number of iterations as in E2;
%[text] (b) with `es` = 0.0001 and the default `nmax`: how many iterations now?
%[text] (c) with the defaults and `'Verbose', true`, so that it prints the table (nothing to store).
root_E10a = NaN
iters_E10a = NaN
iters_E10b = NaN
% E10 (c): edit the code between these lines (use as many lines as you need)
% ------------------------------------------- %

% ------------------------------------------- %
%%
%[text] **E11.** The section below calls `my_bisection_opt` with a negative tolerance. The `try`/`catch` block from Lecture 6.1 runs the `catch` part when the `try` part stops with an error, and keeps MATLAB's message in `E11_msg`. Run it and read the message. Then run `my_bisection(f_o2, 20, 100, -1, 100)` in the Command Window: what does the old function do with the same tolerance, and why is the error from `my_bisection_opt` better?
E11_msg = "";
if exist('my_bisection_opt', 'file')
    try
        my_bisection_opt(f_o2, 20, 100, -1);
    catch err
        E11_msg = string(err.message);
    end
end
E11_msg
E11_stopped = E11_msg ~= ""
E11 = "";
%%
%[text] ## F. A Newton-Raphson function
%[text]
%[text] In Week 6 you wrote Newton-Raphson as a `for` loop with a fixed number of iterations. Each step slides down the tangent line to the x-axis:
%[text] x_new = x − f(x) / f′(x)
%[text] **F1.** Newton needs the derivative too. Replace the placeholder with an anonymous function `dconc` for the derivative of C(t) = 10 (e^(−0.15 t) − e^(−1.2 t)). (The derivative of e^(at) is a·e^(at).) The derivative of C(t) − 2 is the same.
dconc = @(t) NaN * t;     % F1: replace this with your anonymous function
dconc_at_4 = dconc(4)
%%
%[text] **F2.** Write the function file `my_newton.m` in `assignments/HW6`, with the first line
%[text] `function [root, iters, hist] = my_newton(f, df, x0, es, nmax)`
%[text] - `f` and `df` are handles for the function and its derivative; `x0` the starting guess; `es` and `nmax` as before.
%[text] - Before the loop: `iters = 0`, `ea = Inf`, `x = x0`, `hist.x = []`, `hist.err = []`.
%[text] - While `ea > es` and `iters < nmax`: compute `x_new`, add 1 to `iters`, compute `ea = abs((x_new - x) / x_new) * 100` (Newton has an old value from the very first step), then set `x = x_new` and store `hist.x(iters)` and `hist.err(iters)`.
%[text] - If `df(x)` is 0 the step divides by zero: stop with an `error` message instead.
%[text] - At the end `root` is the last `x`. Add help lines. \
rehash
newton_found = exist('my_newton', 'file')
%%
%[text] **F3.** Use `my_newton` on the drug problem: the function C(t) − 2, its derivative, starting guess 10 hours, `es` = 0.001, `nmax` = 100. Collect all three outputs (name the struct `hist_F3`).
root_F3 = NaN
iters_F3 = NaN
%%
%[text] **F4.** Use `my_newton` on the oxygen problem, starting from 40 mmHg with `es` = 0.01 and `nmax` = 100. The derivative of the Hill equation is given. Collect the three outputs as `root_F4`, `iters_F4` and `hist_F4`.
df_o2 = @(p) 2.7 * 26.8^2.7 * p.^1.7 ./ (p.^2.7 + 26.8^2.7).^2;
root_F4 = NaN
iters_F4 = NaN
%%
%[text] **F5.** Compare the two methods on the oxygen problem in one graph: `semilogy` of `hist_E2.err` and of `hist_F4.err` against their iteration numbers, both with markers, with `hold on`, a legend ("Bisection", "Newton"), axis labels and a title.
clf
% F5: edit the code between these lines (use as many lines as you need)
% ------------------------------------------- %

% ------------------------------------------- %
f5_lines = numel(findobj(gca, 'Type', 'line'))
%%
%[text] **F6.** Which method needed fewer iterations on the oxygen problem? What does Newton need from you that bisection does not, and what does bisection guarantee that Newton does not?
F6 = "";
%%
%[text] **F7.** Run `my_newton` on the drug problem again (C(t) − 2, same derivative, `es` = 0.001, `nmax` = 100), but this time start at **0.5 hours** instead of 10.
root_F7 = NaN
%%
%[text] **F8.** Plot `conc` from 0 to 24 hours with `fplot` and the line `yline(2)`. Explain why F7's answer is different from F3's even though the function is the same.
F8 = "";
%%
%[text] ### Help text and local functions
%[text] **Help text.** The comment lines right after the `function` line are the function's help text. `help my_newton` prints them, exactly as `help fzero` prints the help of a built-in function. The first help line is the most important one: start it with the function name in capitals and one sentence that says what the function does. The lines after it usually describe the inputs and outputs. `evalc('help my_newton')` captures what `help` prints as text instead of printing it, so a program (or a checker) can look inside it.
%[text] **Local functions.** One function file can hold more than one function. The first one is the **main** function: it has the file's name, and it is the only one that the Command Window, scripts and other files can call. Every function written below it in the same file is a **local function**: a helper that only the code in that file can see. Local functions are useful for small steps that nobody else needs. A script may end with local functions too; they must come after all of the script's own code, and again only that script can call them.
%[text] Here is a file `hw6_dose.m` with a main function and one local function (you do not need to make it):
%[text] `function dose_mg = hw6_dose(weight_kg)`
%[text] `% HW6_DOSE  drug dose (mg) for a patient, 15 mg/kg, capped at 1000 mg`
%[text] `dose_mg = cap_dose(15 * weight_kg);`
%[text] `end`
%[text] `function y = cap_dose(x)`
%[text] `% local function: only code in hw6_dose.m can call it`
%[text] `y = min(x, 1000);`
%[text] `end`
%[text] # Your turn
%[text] **F9.** Open your `my_newton.m` and make sure its **first** help line (the comment line right after the `function` line) names the method: it must contain the word **Raphson**. Save it. The first line below captures what `help` prints. The second line gives 1 (true) if the help text contains "Raphson".
rehash
newton_help = evalc('help my_newton');
F9_help_ok = contains(newton_help, "Raphson", 'IgnoreCase', true)
%%
%[text] **F10.** Without making the file, work out what `hw6_dose(82)` returns for an 82 kg patient.
F10_dose = NaN
%%
%[text] **F11.** A classmate types `cap_dose(1500)` in the Command Window. What happens, and why?
F11 = "";
%%
%[text] ### Finishing a figure and saving it
%[text] A plot that goes into a report or a lab notebook needs a few finishing touches, and then it has to be saved as a picture file.
%[text] - `xlim([a b])` and `ylim([c d])` set the range of each axis. Called with no input, `xlim` **returns** the current range, so `[xlim ylim]` is a row of four numbers.
%[text] - `grid on` draws grid lines, which make it easier to read values off the plot.
%[text] - To mark a point, plot it on its own with a marker: `plot(x0, y0, 'ro', 'MarkerFaceColor', 'r')` (use `hold on` first so that the curve stays). `text(x, y, 'label')` writes a label with its left end at the point (x, y), in the units of the axes.
%[text] - `exportgraphics(gcf, 'name.png')` saves the current figure (`gcf`) as a PNG file. Give it a path to choose the folder. `isfile(name)` is 1 (true) once the file exists. \
%[text] ### Example
%[text] The 50 % point of the oxygen dissociation curve (P50 = 26.8 mmHg), marked and labeled.
sat_curve = @(p) p.^2.7 ./ (p.^2.7 + 26.8^2.7);
clf
fplot(sat_curve, [0 120])
hold on
plot(26.8, 0.5, 'ro', 'MarkerFaceColor', 'r')
text(30, 0.45, 'P50 = 26.8 mmHg')
hold off
xlim([0 120]); ylim([0 1]); grid on
xlabel('Oxygen partial pressure (mmHg)')
ylabel('Hemoglobin saturation (fraction)')
title('Oxygen dissociation curve')
example_limits = [xlim ylim]
%%
%[text] # Your turn
%[text] **F12.** Make the same kind of figure for the 90 % point you found with bisection. The section below computes it as `p90` with `fzero`. Plot `sat_curve` from 0 to 100 mmHg, mark the point (`p90`, 0.9) with a filled marker, label it with `text` (for example "90 % saturation"), set the x axis to 0 to 100 and the y axis to 0 to 1, turn the grid on, and label the axes. Then replace `NaN` with `[xlim ylim]`.
p90 = fzero(@(p) sat_curve(p) - 0.9, [20 100]);
clf
% F12: edit the code between these lines (use as many lines as you need)
% ------------------------------------------- %

% ------------------------------------------- %
F12_limits = NaN
%%
%[text] **F13.** Save the figure from F12 as a PNG file with the name given below (it goes into this week's folder), using `exportgraphics`. Then replace `NaN` with a test that the file exists.
o2_png = fullfile('assignments', 'HW6', 'hw6_o2_curve.png');
% F13: edit the code between these lines (use as many lines as you need)
% ------------------------------------------- %

% ------------------------------------------- %
F13_saved = NaN
%%
%[text] ## G. Printing results neatly (warm-up from Week 4)
%[text]
%[text] This short section is a warm-up from Week 4. A function often ends by printing a report of what it found (the bisection example in section B prints the root with `fprintf`), so it pays to control exactly how that report looks.
%[text] Up to now MATLAB has printed results its own way, `x = 72.0400` and so on. A report or a device display needs control over the layout: how many decimals, how wide each column is, and what text goes around the numbers. `fprintf(format, values)` prints the values inside a **format** text. Every `%` in the format is a slot for the next value:
%[text] - `%d` a whole number, `%f` a decimal number (6 decimals unless you say otherwise), `%s` text.
%[text] - A **width** and a **precision** go between the `%` and the letter: `%8.2f` uses 8 characters in total, with 2 decimals. If the number is shorter it is padded with spaces on the left (right-justified). `%-10s` puts the text on the **left** of a 10-character space.
%[text] - `%e` writes the number in exponent form (`1.500000e+03` means 1.5 × 10^3). `%g` chooses whichever of `%f` and `%e` is shorter and drops trailing zeros.
%[text] - `\n` starts a new line, `\t` is a tab, and `%%` prints a percent sign (a single `%` would start a slot). \
%[text] **One format, many values.** If you give more values than the format has slots, MATLAB uses the format again for the next values, and again, until they run out. With a matrix it takes the values **column by column** (down the first column, then down the second ...). So to print one line per patient, put the patients in the **columns**: stack the row of IDs on top of the row of values, `[ids; values]`, and each column (one ID, one value) fills one line of the format.
%[text] `sprintf` works exactly like `fprintf`, but instead of printing it returns the text, so you can store it in a variable, check it or put it in a title. Use single quotes `'...'` for the format, as in the examples.
%[text] ### Example
fprintf('Heart rate: %d bpm\n', 72)
fprintf('Heart rate: %8.2f bpm\n', 72.04)
fprintf('%-10s|%6.1f\n', 'SpO2', 97.25)
fprintf('%e   %g   %g\n', 0.000123, 0.000123, 250)
fprintf('Saturation\t%d%%\n', 97)
bed = [1 2 3];
temp_C = [36.8 38.2 37.1];
fprintf('Bed %d: %5.1f C\n', [bed; temp_C])
label_text = sprintf('Mean temperature %.1f C', mean(temp_C))
%%
%[text] # Your turn
%[text] **G1.** Use `sprintf` to build one line of a vital-signs display: the text `HR` left-justified in **8** characters, followed by the value 72.04 in **6** characters with **1** decimal. The last line prints the number of characters, which should be 14.
line1 = NaN
line1_length = numel(char(line1))
%%
%[text] **G2.** An ECG is sampled at 1500 Hz and an electrode leaks a current of 0.00002 A. Predict what `%e` gives for 1500 and what `%g` gives for 1500 and for 0.00002. Then check by building the text `sprintf('%e | %g | %g', 1500, 1500, 0.00002)` in `g2_text`.
G2_prediction = "";
g2_text = NaN
%%
%[text] **G3.** Use `sprintf` to build the text `SpO2:`, then a **tab**, then the value 97 as a whole number, then a percent sign. The last line checks for the tab.
spo2_line = NaN
spo2_has_tab = any(char(spo2_line) == 9)
%%
%[text] **G4.** Build a small table with **one** `sprintf` call: one line per patient with the ID as a whole number, a tab, and the heart rate in 6 characters with 1 decimal, each line ending with `\n`. Think about how to arrange `patient_id` and `hr_bpm` in one matrix so that each line gets one patient's ID and heart rate. The last line counts the lines and should print 4.
patient_id = [201 202 203 204];
hr_bpm = [72.4 88.0 101.6 65.2];
hr_table = NaN
hr_table_lines = sum(char(hr_table) == 10)
%%
%[text] ## H. Wrap up
%[text] **H1.** What was the most confusing part of this homework?
H1 = "";
%%
%[text] ## Check and submit
%[text] Press **Run** to run the whole file from top to bottom. The line below checks your answers and lists each one as correct, wrong or blank.
%[text] A few seconds after the run finishes, a PDF of it is saved in this week's homework folder, next to this file. Watch the Command Window for the "Saved" message. Fix what is wrong and press **Run** again as often as you like. Every run saves a new PDF, and each PDF ends with the history of all your runs. Upload the newest PDF to Canvas.
%[text] Upload these files to Canvas with the PDF: your function files `my_bisection.m`, `my_newton.m` and `hw6_map.m` (the PDF shows their results but not their code), and your flowchart picture `hw6_flowchart.png` (or `.jpg`).
%[text] **Grading:** 80% for completion (a full, honest attempt at every question) and 20% for correctness.
check_HW6_1
fprintf('done!!\n')

%[appendix]{"version":"1.0"}
%---
%[metadata:view]
%   data: {"layout":"inline","rightPanelPercent":40}
%---
