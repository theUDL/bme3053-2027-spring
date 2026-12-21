%[text] # Homework 8.1 - Reading, speeding up, debugging, testing and saving your code
%[text] Your programs now have loops, branches and functions. This week is about making them **better**: reading code before you run it, replacing slow loops with array operations, measuring speed, finding bugs with the debugger and the profiler, testing with `assert`, and keeping every version of your work with git. It ends with the **HW 8 speed competition**.
%[text] **Goal:** trace code by hand, vectorize loops with array operations and logical indexing, time code with `tic`/`toc` and `timeit`, preallocate, evaluate functions on 2-D grids with `meshgrid`, use implicit expansion instead of `repmat`, shift signals with `circshift`, use breakpoints and the profiler, write `assert` tests, commit your work with git, clean messy text with string functions, keep a value between function calls with `persistent`, and measure how the time to solve a linear system grows with its size (O(n^3)).
%[text] **Accompaniment:** Lecture 9.1 (Running programs better, reading code, vectorization) and Lecture 9.2 (Version control, debugging, profiling, preallocation, testing). Everything you need to read is in this file.
%[text] **How to work:** each section has a short explanation and an example to run, followed by questions. Click inside a section and press **Ctrl+Enter** (**Cmd+Enter** on a Mac) to run only that section. Replace every `NaN` with your own code and type written answers between the quotes `""`. Where a question says "predict", write your prediction **before** you run the section or read on. This is a week-long assignment, so do a few sections at a time.
%[text] Remember to save your progress as you go!
% Ignore this: it is just code that sets up MATLAB for your homework. Run it every time you start working on your homework.
clear; close all; clc;
course_setup;   % finds your course folder and sets MATLAB up
%%
%[text] ## A. Reading code
%[text]
%[text] Most of the code you will meet was written by someone else: a lab mate, a company, or you six months ago. Before you run code, **read** it. Reading code is a skill, and it is a big part of every exam.
%[text] - **Find the inputs and outputs.** What does the code need before it starts, and what does it leave behind?
%[text] - **Read the comments and the names.** `sugarLevels` and `extremes` tell you more than `x` and `y`.
%[text] - **Trace it.** Pretend to be the computer. Keep a small table with one column per variable and write down every new value, line by line, loop by loop.
%[text] - **Check the edges.** What happens on the first and last pass of a loop? What if a value sits exactly on a boundary, like `hr == 100`? \
%[text] ### Example
%[text] Trace this loop by hand. The list shows the values at the end of each pass.
%[text] `total = 0;`
%[text] `for k = 1:4`
%[text] `    total = total + 2*k;`
%[text] `end`
%[text] - pass 1: k = 1, total = 0 + 2 = 2
%[text] - pass 2: k = 2, total = 2 + 4 = 6
%[text] - pass 3: k = 3, total = 6 + 6 = 12
%[text] - pass 4: k = 4, total = 12 + 8 = 20 \
total = 0;
for k = 1:4
    total = total + 2*k;
end
total
%%
%[text] # Your turn
%[text] **A1.** Trace this code by hand **without running it**, then write the final value of `asum`. (Hint: make a table with columns `a` and `asum`.)
%[text] `asum = 0;`
%[text] `for a = 1:5`
%[text] `    asum = asum + a^3 + a^2 + a;`
%[text] `end`
A1_asum = NaN;
%%
%[text] **A2.** What value does the loop variable `i` hold after this loop has finished? Decide first, then check in the Command Window.
%[text] `for i = 1:1:6`
%[text] `end`
i_after_loop = NaN;
%%
%[text] **A3.** In your own words, what does this code do? Be exact about the numbers.
%[text] `hr = input('Enter heart rate: ');`
%[text] `if (hr < 60) || (hr > 100)`
%[text] `    disp('Warning, abnormal heart rate');`
%[text] `end`
A3 = "";
%%
%[text] **A4.** **Do not run this one.** What happens when it runs, and why? (If you do run it by accident, press **Ctrl+C** in the Command Window to stop it.)
%[text] `A = 10;`
%[text] `while (A >= 10)`
%[text] `    B = A - 1`
%[text] `end`
A4 = "";
%%
%[text] **A5.** The code below is supposed to collect the positions of blood sugar readings that are **below** 4.0 mmol/L **or above** 7.8 mmol/L. It runs without an error message, but it is wrong. There are two mistakes of the same kind. What kind of error are they, and what are the two mistakes?
%[text] `extremes = [];`
%[text] `for n = 1:length(sugarLevels)`
%[text] `    if (sugarLevels(n) > 4.0) && (sugarLevels(n) > 7.8)`
%[text] `        extremes(end+1) = n;`
%[text] `    end`
%[text] `end`
A5 = "";
%%
%[text] **A6.** A function can call itself. This is called **recursion**. Read this function and trace `my_poly_value([2 0 1], 3)` by hand. (Hint: `coeffs(1:end-1)` is all but the last element, so each call works on a shorter vector until only one element is left.)
%[text] `function y = my_poly_value(coeffs, x)`
%[text] `if length(coeffs) > 1`
%[text] `    y = x * my_poly_value(coeffs(1:end-1), x) + coeffs(end);`
%[text] `else`
%[text] `    y = coeffs(1);`
%[text] `end`
%[text] `end`
A6_value = NaN;
%%
%[text] **A7.** Which built-in MATLAB function gives the same answer as `my_poly_value`? (It was in Homework 3. Check with it.)
A7_builtin = "";
%%
%[text] ## B. Vectorization: let the array do the loop
%[text]
%[text] MATLAB was built to work on whole arrays at once. A loop that visits elements one at a time can almost always be replaced by **one array statement**. This is called **vectorization**. The vectorized code is shorter, easier to read, and usually much faster.
%[text] The tools you already know:
%[text] - **Element-by-element operators:** `.*`, `./`, `.^` work on every element. `+`, `-` and multiplying by a scalar already do.
%[text] - **Functions that take whole arrays:** `sum`, `mean`, `max`, `min`, `sqrt`, `exp`, `round`, `abs`, `cumsum` (running total), `diff` (differences between neighbors).
%[text] - **Comparisons give logical arrays:** `hr > 100` is a vector of `true`/`false`, one per reading. `sum(hr > 100)` counts the trues and `mean(hr > 100)` gives the fraction.
%[text] - **Logical indexing:** `hr(hr > 100)` keeps only the readings over 100, and `hr(hr < 0) = 0` changes only the negative ones. Combine conditions with `&` (and), `|` (or) and `~` (not).
%[text] - **`find`** gives the positions of the trues: `find(hr > 100, 1)` is the first one. \
%[text] Note: `&&` and `||` only work on single true/false values, in `if` and `while`. For arrays use `&` and `|`.
%[text] ### Example
%[text] Body mass index for four patients, with a loop and vectorized. `isequal` prints 1 if both give the same answer.
mass_kg = [70 85 62 110];
height_m = [1.75 1.80 1.60 1.85];
bmi_loop = zeros(1, 4);
for k = 1:4
    bmi_loop(k) = mass_kg(k) / height_m(k)^2;
end
bmi_vec = mass_kg ./ height_m.^2;
same_bmi = isequal(bmi_loop, bmi_vec)
obese = bmi_vec(bmi_vec >= 30)
%%
%[text] # Your turn
%[text] Each question gives you a loop. Replace the `NaN` with **one line** that does the same job without a loop. The given loop runs too, so you can compare.
%[text] **B1.** Convert body temperatures from Fahrenheit to Celsius: C = (F - 32) x 5/9.
temps_f = [98.6 100.4 97.9 102.2 99.1];
temps_c_loop = zeros(size(temps_f));
for k = 1:numel(temps_f)
    temps_c_loop(k) = (temps_f(k) - 32) * 5/9;
end
temps_c = NaN
%%
%[text] **B2.** A drug is dosed at 15 mg per kg, but no patient may get more than 1000 mg. (Hint: `min` of an array and a scalar compares every element with the scalar.)
weights_kg = [40 62 70 81 95];
dose_loop = zeros(size(weights_kg));
for k = 1:numel(weights_kg)
    dose_loop(k) = 15 * weights_kg(k);
    if dose_loop(k) > 1000
        dose_loop(k) = 1000;
    end
end
dose_mg = NaN
%%
%[text] **B3.** Count the heart-rate readings above 100 bpm (tachycardia).
hr_bpm = [72 104 98 121 88 101 100 67 133];
count_loop = 0;
for k = 1:numel(hr_bpm)
    if hr_bpm(k) > 100
        count_loop = count_loop + 1;
    end
end
n_tachy = NaN
%%
%[text] **B4.** A sensor sometimes records negative glucose values, which are impossible. Make a copy in which every negative value is replaced by 0. Use logical indexing on the left of the `=`.
glucose_raw = [5.2 -0.3 6.1 5.8 -1.2 7.4];
glucose_clean = glucose_raw;
% B4: edit the code between these lines (use as many lines as you need)
% ------------------------------------------- %

% ------------------------------------------- %
%%
%[text] **Thread (ECG):** in Homework 5.1 you counted beats with a loop over the samples. Here the beat times are known, and `diff` turns them into heart rates without a loop.
%[text] **B5.** These are the times (in seconds) at which an ECG showed a heart beat. Use `diff` to get the RR intervals (the time between beats), then turn every interval into an instantaneous heart rate in bpm (60 divided by the interval).
beat_times = [0.40 1.21 2.00 2.83 3.60 4.45];
rr_s = NaN
hr_inst = NaN
%%
%[text] ### A real signal
%[text] The file `data/HW8/hw8_ecg.mat` holds 20 minutes of an ECG sampled at `fs` = 250 Hz, which is 300,000 samples. `r_true` holds the sample numbers of every R peak (the tall spike of each beat). Sample number k was taken at time (k - 1)/fs seconds. With 300,000 values, vectorized code really matters.
load(fullfile('data', 'HW8', 'hw8_ecg.mat'));
n_samples = numel(ecg)
n_beats = numel(r_true)
plot((0:2499)/fs, ecg(1:2500))
xlabel('Time (s)')
ylabel('ECG (mV)')
title('First 10 seconds of the HW 8 ECG')
%%
%[text] **B6.** Answer each with one line, no loops.
%[text] - What fraction of the ECG samples are above 0.5 mV?
%[text] - What is the sample number of the **first** sample above 1.2 mV? (Use `find` with a second input.)
%[text] - What is the mean heart rate in bpm over the whole record? (The RR intervals in samples are `diff(r_true)`. Divide by `fs` to get seconds.) \
frac_above_half = NaN
first_above_1p2 = NaN
hr_mean_bpm = NaN
%%
%[text] **B7.** How many beats have an instantaneous heart rate above 120 bpm? Build on B5 and B6.
n_fast_beats = NaN
%%
%[text] ## C. How fast is it? tic, toc and timeit
%[text]
%[text] To find out whether a change made your code faster, **measure** it.
%[text] - `tic` starts a stopwatch and `toc` reads it: `tic; ...code...; t = toc;`. Simple, but one run is noisy: other programs, the first-run warm-up and the clock's resolution all change the result.
%[text] - `timeit(f)` runs a function several times and returns a typical time in seconds. It needs a **function handle** with no inputs (Lecture 7.2): `timeit(@() sqrt(x))`. Use it whenever you compare two versions.
%[text] - Only compare times measured on the same computer, the same data and the same MATLAB session. \
%[text] ### Example
x_big = rand(1, 1e6);
tic
roots_loop = zeros(size(x_big));
for k = 1:numel(x_big)
    roots_loop(k) = sqrt(x_big(k));
end
t_loop_example = toc
t_vec_example = timeit(@() sqrt(x_big))
%%
%[text] # Your turn
%[text] **C1.** Predict: which will be faster for a million values, the loop in B1 or your one-line version, and by roughly how many times?
C1_prediction = "";
%%
%[text] **C2.** Time both versions of the temperature conversion on a million temperatures. Use `tic`/`toc` around the given loop (already done), and `timeit` with a function handle for your vectorized line. Then work out the speed-up (loop time divided by vectorized time). Your numbers will differ from your classmates'.
many_f = 97 + 5 * rand(1, 1e6);
tic
many_c = zeros(size(many_f));
for k = 1:numel(many_f)
    many_c(k) = (many_f(k) - 32) * 5/9;
end
t_temp_loop = toc
t_temp_vec = NaN
speedup_temp = NaN
%%
%[text] **C3.** Why is `timeit` a better way to compare two versions of code than a single `tic`/`toc`?
C3 = "";
%%
%[text] ## D. Preallocation
%[text]
%[text] You met preallocation in Homework 4. When a loop fills an array one element at a time and the array is not big enough yet, MATLAB has to find a bigger piece of memory and copy every old value into it. For a million elements that copying can happen a million times. Making the array full size **before** the loop, with `zeros(1, n)`, avoids all of it.
%[text] The MATLAB Editor warns you: an orange underline under the array name with the message "The variable appears to change size on every loop iteration. Consider preallocating for speed."
%[text] ### Example
n_steps = 200000;
tic
grown = [];
for k = 1:n_steps
    grown(k) = k^2;
end
t_grow = toc
tic
prealloc = zeros(1, n_steps);
for k = 1:n_steps
    prealloc(k) = k^2;
end
t_prealloc = toc
%%
%[text] # Your turn
%[text] **D1.** This question was on a past exam. Which code is more efficient, and why?
%[text] `% code 1`
%[text] `nRands = 1000000;`
%[text] `for i = 1:nRands`
%[text] `    rand_array(i) = rand(1);`
%[text] `end`
%[text] `% code 2`
%[text] `nRands = 1000000;`
%[text] `rand_array = zeros(1, nRands);`
%[text] `for i = 1:nRands`
%[text] `    rand_array(i) = rand(1);`
%[text] `end`
D1 = "";
%%
%[text] **D2.** A drug is eliminated at 8% per hour, starting from 50 mg/L. The loop below fills in the concentration for 2000 time steps of 0.1 hours. Preallocate `conc` by replacing the `NaN` with a row of the right number of zeros. The next line prints the number of elements **before** the loop, which should be 2000.
conc = NaN;            % D2: preallocate here
D2_size_before_loop = numel(conc)
conc(1) = 50;
for k = 2:2000
    conc(k) = conc(k-1) * (1 - 0.08 * 0.1);
end
conc_last = conc(end)
%%
%[text] **D3.** Is there a way to write D2 with **no loop at all**? Each step multiplies by the same factor, so the concentration after k-1 steps is 50 times the factor to the power k-1. Write it as one vectorized line and check that it matches.
conc_vec = NaN;
D3_matches = isequal(size(conc_vec), size(conc)) && max(abs(conc_vec - conc)) < 1e-9
%%
%[text] ## E. Debugging
%[text]
%[text] There are three kinds of error (Lecture 9.1):
%[text] - **Syntax error:** the code breaks the rules of the language, like a missing `*` or `end`. The Editor underlines it in red and nothing runs.
%[text] - **Run-time error:** the syntax is fine, but a line fails when it runs. MATLAB stops and prints a red message.
%[text] - **Logic error:** no message at all, but the answer is wrong. The hardest kind to find. \
%[text] ### Reading an error message
%[text] A run-time error message tells you **what** went wrong and **where**: `Unrecognized function or variable 'n'.` then `Error in myscript (line 6)`. Click the blue link to jump to that line. Read the message slowly: it usually names the variable or the operation.
%[text] ### The debugger
%[text] - **Breakpoint:** click the line number in the Editor (a red dot appears). Run the file; MATLAB pauses **before** that line runs, and the prompt changes to `K>>`.
%[text] - While paused, look at the Workspace or hover over a variable to see its value. You can type commands at `K>>`.
%[text] - **Step** runs one line. **Step In** goes inside a function call on that line. **Continue** runs to the next breakpoint. **Stop** (Quit Debugging) ends the run.
%[text] - From the Command Window: `dbstop in myfile at 12` sets a breakpoint, `dbstop if error` makes MATLAB pause at whatever line errors, and `dbclear all` removes every breakpoint. \
%[text] # Your turn
%[text] **E1.** This is textbook Exercise 4.2 with fixed values. It is meant to add up the positive values. Remove the `%` from the five loop lines, run the section, read the error, fix it, and run again until it works. (There are two separate bugs.) Then change the last `NaN` to `total_pos`.
vals = [3 -7 0 5 -2 8 -10 4];
% for k = 1:numel(vals)
%     if vals(n) > 0
%         total_pos = total_pos + vals(n);
%     end
% end
sum_positive_loop = NaN
%%
%[text] **E2.** What were the two bugs, and what did the error messages say?
E2 = "";
%%
%[text] **E3.** Write E1 again as **one** vectorized line with logical indexing.
sum_positive_vec = NaN
%%
%[text] ### Debugging a function file
%[text] `hw8_quadratic_buggy.m` in `assignments/HW8` is meant to evaluate a\*x^2 + b\*x + c at every value in `xs`, where `coeffs = [a b c]`. It has four bugs.
%[text] 1. Open it (`edit hw8_quadratic_buggy`) and use **Save As** to save a copy called `hw8_quadratic.m` in the same folder. Fix the **copy**, never the original.
%[text] 2. In the Command Window, run `hw8_quadratic([1 2 1], 3)`. Read the error.
%[text] 3. Set a breakpoint on the first line of code in `hw8_quadratic.m`, run the call again, and step through it line by line, watching the Workspace.
%[text] 4. Fix one bug, run again, and repeat until `hw8_quadratic([1 2 1], 3)` gives the right answer **and** `hw8_quadratic([1 2 1], -1:0.5:3)` works. Work out the right answer for x = 3 by hand first! \
%[text] **E4.** What did the first error message say, what kind of error is it, and which line caused it?
E4 = "";
%%
%[text] **E5.** One bug gives a wrong answer with no message at all. What kind of error is that, and which line was it?
E5 = "";
%%
%[text] **E6.** When everything is fixed, replace the `NaN`s with calls to your `hw8_quadratic`.
y_at_3 = NaN
ys_curve = NaN
%%
%[text] **E7.** Clear your breakpoints with `dbclear all`. Then type `dbstop if error` in the Command Window and run `hw8_quadratic_buggy([1 2 1], 3)`. What does the prompt change to, and what does MATLAB show you in the Editor? (Type `dbquit` and then `dbclear all` afterwards.)
E7 = "";
%%
%[text] **E8.** A logic error from the lecture: this function is meant to return the mean of two numbers, but `meanValue(3, 4)` returns 5. Fix the formula in the line below so that `mean_fixed` is the mean of `x` and `y`.
%[text] `function m = meanValue(x, y)`
%[text] `m = x + y / 2;`
%[text] `end`
x = 3;
y = 4;
mean_fixed = NaN
%%
%[text] ## F. The profiler: where does the time go?
%[text]
%[text] `timeit` tells you **how long** code takes. The **profiler** tells you **where** the time goes: which functions and which lines. Speed up the slowest part first. Making a line that takes 1% of the time twice as fast gains nothing.
%[text] Run these lines in the **Command Window**. `hw8_entry_starter` is the slow dose finder you will speed up in section I (open it and read the comments at the top first). It takes about 10 seconds on its own, and much longer with the profiler on, so be patient.
%[text] `hw8_entry_starter` is a **function**, so it cannot be run with the Run button: it needs its input, the name of a patient file. `hw8_practice_file` gives it.
%[text] `file = hw8_practice_file();`
%[text] `profile on`
%[text] `[mean_dose, frac_none] = hw8_entry_starter(file);`
%[text] `profile viewer`
%[text] The Profile Summary lists every function that ran, with the number of **Calls**, the **Total Time** (including the functions it called) and the **Self Time** (its own lines only). Click `hw8_entry_starter` to see the lines that took the most time and how many times each line ran. Type `profile off` when you are done.
%[text] The profiler itself slows code down a lot (it is timing every line), so use it to find **where** the time goes and `timeit` to measure **how much**.
%[text] # Your turn
%[text] **F1.** In the profiler, which **line** of `hw8_entry_starter` takes the most time, and what does it do?
F1 = "";
%%
%[text] **F2.** How many times was the local function `saturation` called? (It is at the bottom of the list in the Profile Summary.)
F2_calls = NaN;
%%
%[text] **F3.** How many times did the line `fgetl(fid);  % skip the patients before this one` run? (Look at the "Calls" column in the list of lines.)
F3_line_calls = NaN;
%%
%[text] **F4.** The file has only 500 patients. Why does that line run millions of times?
F4 = "";
%%
%[text] **F5.** Base MATLAB has a function that reads a whole file of numbers (with a header line) into a matrix in one call. Search the documentation (`doc`, then search for "read matrix from file") and write its name.
F5_function = "";
%%
%[text] ## G. Testing with assert
%[text]
%[text] A **test** runs your code on an input whose answer you already know and checks the result. `assert(condition, message)` does nothing when the condition is true and stops with your message when it is false. A test script is a list of `assert` lines; if it runs to the end, every test passed. Re-run it after every change, so you know at once if you broke something.
%[text] - Work out the expected answers **by hand**, not with the code you are testing.
%[text] - Compare decimals with a tolerance: `assert(abs(got - want) < 1e-9)`, not `==`.
%[text] - Test the edges too: the smallest and largest input, a value on a boundary, an empty array. \
%[text] ### Example
bmi = @(m, h) m ./ h.^2;
assert(bmi(100, 2) == 25, 'bmi: 100 kg and 2 m should give 25')
assert(isequal(bmi([50 100], [1 2]), [50 25]), 'bmi should work on arrays')
disp('All bmi tests passed')
%%
%[text] # Your turn
%[text] **G1.** `f_to_c` below is meant to turn Fahrenheit into Celsius. Work out by hand what 212 F should give, and type it in `G1_expected`. The test then runs and `G1_test_passed` shows whether the function passed.
f_to_c = @(f) f - 32 * 5/9;
G1_expected = NaN;
G1_test_passed = false;
if ~isnan(G1_expected)
    try
        assert(abs(f_to_c(212) - G1_expected) < 1e-9, 'f_to_c(212) is wrong')
        G1_test_passed = true;
    catch err
        disp(err.message)
    end
end
G1_test_passed
%%
%[text] **G2.** Your test caught a logic error. Write a corrected function handle in `f_to_c_fixed` (replace `@(f) NaN`). The three `assert` lines are the tests; when the section runs without stopping, the fix is right.
f_to_c_fixed = @(f) NaN;
G2_values = f_to_c_fixed([32 212 98.6])
if ~any(isnan(G2_values))
    assert(abs(f_to_c_fixed(32) - 0) < 1e-9, 'freezing point should be 0 C')
    assert(abs(f_to_c_fixed(212) - 100) < 1e-9, 'boiling point should be 100 C')
    assert(abs(f_to_c_fixed(98.6) - 37) < 1e-9, 'body temperature should be 37 C')
    disp('All f_to_c tests passed')
end
%%
%[text] **G3.** Why must the expected answers in a test be worked out by hand (or from a trusted source) and not by running the code being tested?
G3 = "";
%%
%[text] ## H. Version control with git
%[text]
%[text] **Version control** keeps every saved version of your project, with a note about what changed and when. You can see the history, compare versions, go back when an "improvement" breaks everything, and share the work with others. **Git** is the version control system almost everyone uses, and GitHub is a website that stores git projects online. You used git in week 1 when you ran `git clone` to get this course.
%[text] The words you need:
%[text] - **Repository (repo):** a folder whose history git keeps, in a hidden `.git` folder inside it.
%[text] - **Commit:** a saved snapshot of the files, with a message and a unique **hash** (an ID such as `3f9a2c1`).
%[text] - **Staging:** `git add file` chooses which changes go into the next commit; `git commit -m "message"` saves them.
%[text] - **`git status`** shows what has changed and what is staged. **`git diff`** shows the changed lines. **`git log --oneline`** lists the commits, newest first.
%[text] - **`.gitignore`:** a text file listing files git should never track, such as `*.asv` (MATLAB autosaves) or large data files.
%[text] - **Remote and push:** `git push` sends your commits to a copy on a server such as GitHub. \
%[text] You cannot push to the course repository (it belongs to the instructor), so for the competition you will make **your own** repository inside a folder that the course repository ignores.
%[text] ### Where to type git commands
%[text] On Windows use **Git Bash**; on a Mac use **Terminal**. You can also type them in the MATLAB Command Window with a `!` in front, for example `!git status`. The first time you ever commit, tell git who you are (once per computer):
%[text] `git config --global user.name "Your Name"`
%[text] `git config --global user.email "you@usf.edu"`
%[text] # Your turn
%[text] Do these steps in order. `cd` moves you into a folder; replace the start of the path with wherever your course folder is.
%[text] 1. `cd` into your course folder, then into `assignments/HW8`. Make the competition folder and turn it into a repository: `mkdir hw8_competition`, `cd hw8_competition`, `git init`.
%[text] 2. Copy the starter into it under the competition name: `cp ../hw8_entry_starter.m hw8_entry.m` (or, in the MATLAB Command Window: `copyfile(fullfile('assignments', 'HW8', 'hw8_entry_starter.m'), fullfile('assignments', 'HW8', 'hw8_competition', 'hw8_entry.m'))`). Open `hw8_entry.m` and change its first line to `function [mean_dose, frac_none] = hw8_entry(file)`. Save it.
%[text] 3. Run `git status`. Note the word git uses for `hw8_entry.m` (H1).
%[text] 4. `git add hw8_entry.m` then `git commit -m "Starter version of hw8_entry"`.
%[text] 5. Make a file called `.gitignore` in `hw8_competition` containing the two lines `*.asv` and `*.mat`. Then `git add .gitignore` and `git commit -m "Ignore autosaves and data"`.
%[text] 6. Every time you improve `hw8_entry.m` in section I and `hw8_check_entry` shows the answer is still right (or better), commit again with a message that says what you changed: `git add hw8_entry.m` then `git commit -m "Read the file once with readmatrix"`. Use `git diff` before you add, to see exactly what changed.
%[text] 7. When you are finished, run `git log --oneline`. \
%[text] You do **not** need to push this repository to GitHub. Here git keeps the history of your own work; the competition entry itself is uploaded to Canvas (section I).
%[text] **H1.** In step 3, what word did `git status` use for a file that git is not tracking yet?
H1_status_word = "";
%%
%[text] **H2.** What does `git add` do? What would happen if you ran `git commit` without it?
H2 = "";
%%
%[text] **H3.** Why put `*.asv` in `.gitignore`?
H3 = "";
%%
%[text] **H4.** After step 7, copy the short hash of your newest commit (the 7 characters at the start of the first line of `git log --oneline`) and the number of commits in your log.
H4_commit_hash = "";
H4_n_commits = NaN;
%%
%[text] ## I. The HW 8 competition: the fastest dose finder
%[text]
%[text] A new drug works only if its peak concentration in the blood is above 5 mg/L, and it is toxic above 7 mg/L. Patients absorb and clear it at different rates, so each needs their own dose. `hw8_entry_starter` simulates every patient in a file at 23 candidate doses, finds each patient's smallest safe dose, and returns the mean dose and the fraction of patients with no safe dose (its comments explain the model). It gets the right answer, but it takes about **10 seconds**.
%[text] Your challenge: make `hw8_entry` as **fast** as possible **without changing the answer**. There are **4 places** in the starter that slow it down. Find them (section F) and fix them.
%[text] - Your entry is `hw8_competition/hw8_entry.m`, made in section H. Its first line must stay `function [mean_dose, frac_none] = hw8_entry(file)`. Read the patients from the file it is given: the hidden files have other patients, and not always 500 of them. Keep the settings at the top (doses, `C_eff`, `C_tox`, `t_end`, `n_steps`) and the method (Euler steps): the answer must be exactly what the starter would give for that file. Base MATLAB only. No `persistent` or `global` variables (they could remember the answer between timing runs), no files written, no plots, no printing. Helper functions go at the end of `hw8_entry.m`, as local functions.
%[text] - `hw8_entry.m` is a function, so pressing Run on it fails ("Not enough input arguments"). Open **`hw8_run_entry.m`** (in `assignments/HW8`) and press Run instead: it calls your `hw8_entry` with the practice file and tells you whether the answer is still right. Set breakpoints in `hw8_entry.m` and run `hw8_run_entry` to step through your code.
%[text] - Run `hw8_check_entry` in the Command Window (after running `activate` once, so MATLAB can find your new folder). It checks the answer, times your entry with `timeit`, and tells you how many times faster than the starter it is.
%[text] **How to enter:** upload the single file `hw8_entry.m` (from `hw8_competition`) to the separate Canvas assignment **"Homework 8: Speed Competition"**, not with this homework's PDF. Keep its first line exactly `function [mean_dose, frac_none] = hw8_entry(file)`. The instructor runs every entry on the same computer with the same code. Pushing to GitHub is not required.
%[text] **Scoring:** your entry runs on three hidden patient files. It must get the right answer on each; the fastest total time wins. An entry that gets a file wrong (or stops with an error) ranks below every entry that got them all right. Winners are announced on Tuesday 3/30, and they win **chocolate**.
%[text] A good plan, using everything in this homework:
%[text] 1. Profile the starter (section F). Fix one slow place at a time, starting with the slowest.
%[text] 2. After **every** change, run `hw8_run_entry` or `hw8_check_entry`: the answer must not change (section G: that is your test). Then commit (section H), so you can go back if a change breaks something.
%[text] 3. Profile again after each fix: once one slow place is gone, a different one becomes the slowest.
%[text] 4. The last and hardest step: does the code need a loop over the patients and the doses at all? (Sections B and K.)
%[text] **I1.** Copy your time and the starter's time from your last `hw8_check_entry` report, and the speed-up it printed.
competition_time_s = NaN;
competition_starter_s = NaN;
competition_speedup = NaN;
%%
%[text] **I2.** What were the 4 slow places, and what did you change in each? Which change gave the biggest speed-up?
I2 = "";
%%
%[text] ## K. 2-D grids without loops
%[text]
%[text] Vectorization also works in two dimensions. To evaluate a formula f(x, y) at every pair of an x vector and a y vector, you could write a double loop. Instead, `[X, Y] = meshgrid(x, y)` makes two matrices of the same size: every **row** of `X` is a copy of `x`, and every **column** of `Y` is a copy of `y`. Then one element-by-element expression evaluates f on the whole grid at once: element (i, j) belongs to `y(i)` and `x(j)`.
%[text] - Show the result with `surf(X, Y, Z)` (a 3-D surface), `contour(X, Y, Z)` (lines of equal value) or `imagesc(x, y, Z)` (colors).
%[text] - `repmat(A, m, n)` tiles copies of `A`, m down and n across. You often do not need it: when a **column** and a **row** meet in `+`, `-`, `.*` or `./`, MATLAB expands them to a full matrix by itself (**implicit expansion**). `col + row` gives the same matrix as `repmat(col, 1, numel(row)) + repmat(row, numel(col), 1)`.
%[text] - `circshift(x, k)` moves every element of a vector k places to the right; the elements that fall off the end come back in at the start (they **wrap around**). `flip(x)` reverses the order. \
%[text] ### Example
%[text] A laser spot on the skin has a Gaussian intensity profile, I(x, y) = exp(−(x² + y²) / (2σ²)) with σ = 1.5 mm. Double loop, then grid:
xs_mm = -4:0.5:4;
ys_mm = -3:0.5:3;
sigma_mm = 1.5;
spot_loop = zeros(numel(ys_mm), numel(xs_mm));
for i = 1:numel(ys_mm)
    for j = 1:numel(xs_mm)
        spot_loop(i, j) = exp(-(xs_mm(j)^2 + ys_mm(i)^2) / (2*sigma_mm^2));
    end
end
[Xs, Ys] = meshgrid(xs_mm, ys_mm);
spot_grid = exp(-(Xs.^2 + Ys.^2) / (2*sigma_mm^2));
same_spot = isequal(spot_loop, spot_grid)
clf
imagesc(xs_mm, ys_mm, spot_grid); axis image; colorbar
xlabel('x (mm)'); ylabel('y (mm)'); title('Laser spot intensity')
%[text] And `repmat` against implicit expansion, then `circshift` and `flip` on a short signal:
base_col = [1; 2; 3];
step_row = [10 20];
same_expand = isequal(repmat(base_col, 1, 2) + repmat(step_row, 3, 1), base_col + step_row)
sig_demo = [5 6 7 8];
shifted_demo = circshift(sig_demo, 1)
flipped_demo = flip(sig_demo)
%%
%[text] # Your turn
%[text] **Thread (drug dosing):** the IV model from Homeworks 2.1 and 3.1 (same model, different patient: k = 0.2 per hour). Earlier you computed one curve; here you compute a whole table of curves, one per dose, without a loop.
%[text] **K1.** After an IV bolus, the plasma concentration (mg/L) is C = dose / V · e^(−k t), with V = 40 L and k = 0.2 per hour. The loop below fills a table with one **row** per dose and one **column** per time. Use `meshgrid` (with the times first, so that the columns go with time) to compute the same matrix as `C_grid` without a loop. The next line checks it against the loop. Then show it with `surf(T, D, C_grid)` (or `contour`), with axis labels.
doses_mg = 100:100:500;
t_h = 0:0.5:24;
C_loop = zeros(numel(doses_mg), numel(t_h));
for i = 1:numel(doses_mg)
    for j = 1:numel(t_h)
        C_loop(i, j) = doses_mg(i) / 40 * exp(-0.2 * t_h(j));
    end
end
C_grid = NaN;
K1_matches = isequal(size(C_grid), size(C_loop)) && max(abs(C_grid(:) - C_loop(:))) < 1e-12
clf
% K1: edit the code between these lines (use as many lines as you need)
% ------------------------------------------- %

% ------------------------------------------- %
%%
%[text] **K2.** Three patients' heart rates (bpm) were recorded every minute for four minutes. Their resting rates are in the column `hr_base`. Subtract each patient's resting rate from their own row in **one** line with implicit expansion (no `repmat`, no loop), to get the rise above rest.
hr_minutes = [72 80 95 101; 65 70 84 90; 80 82 88 99];
hr_base = [70; 64; 78];
hr_rise = NaN
%%
%[text] **K3.** `x_sig` is a short pressure signal. Use `circshift` to delay it by one sample, and then compute `x_step = x_sig - circshift(x_sig, 1)` (each sample minus the one before it). Look at the **first** element of `x_step`: which two samples does it subtract? (`diff(x_sig)` gives the other differences without this wrap-around, but it is one element shorter.)
x_sig = [80 84 95 110 104 92 85];
x_step = NaN
%%
%[text] ## L. Cleaning text before you use it
%[text]
%[text] Numbers from a monitor are tidy. Text typed by people is not. A sex column from three clinics might hold `"  Male"`, `"female "`, `"F"` and `"m"`, all meaning one of two things; drug names arrive as `"Metformin"`, `"metformin "` and `"METFORMIN"`; and a device may send its vitals as one line of text, `"HR=72; SpO2=97"`. Before you can count, compare or average anything, you **clean** the text. A few functions do almost all of the work, and each one works on a whole string array at once (no loop):
%[text] - `strip(s)` (or `strtrim(s)`) removes spaces at the start and end. Spaces you cannot see are the most common reason two "equal" labels are not equal.
%[text] - `lower(s)` and `upper(s)` change the case, so `"F"` and `"f"` become the same label.
%[text] - `replace(s, old, new)` swaps every `old` for `new` (`strrep` does the same).
%[text] - `contains(s, pattern)`, `startsWith(s, pattern)` and `endsWith(s, pattern)` give one `true`/`false` per element, ready for `sum` or logical indexing. Add `'IgnoreCase', true` to ignore case.
%[text] - `split(s, delimiters)` cuts one string into pieces at every delimiter (you can give several) and returns a column. `strsplit` is the older version for character vectors.
%[text] - `str2double(s)` turns text into numbers, one per element, and gives `NaN` for anything it cannot read. It ignores spaces at the ends, but careful: it treats a comma as a thousands separator, so `str2double("36,8")` is 368, not 36.8.
%[text] - `isletter(c)` and `isspace(c)` test **every character** and return one `true`/`false` per character; `sum` then counts them. \
%[text] **Strings and character vectors.** Double quotes make a **string**: `"Metformin"` is one element, and `numel` of it is 1 (use `strlength` for the number of characters). Single quotes make a **character vector**: `'Metformin'` is a row of 9 characters, and `numel` is 9. A list of names of different lengths fits naturally in a string array, `["Kim" "Patel"]`. It matters most when you compare: `==` on two strings compares whole words, but `==` on two character vectors compares letter by letter and errors if the lengths differ (use `strcmp` for those). All the functions above accept both kinds.
%[text] ### Example
raw_drug = ["  Metformin", "metformin ", "INSULIN glargine", "Insulin lispro"];
drug_clean = lower(strip(raw_drug))
is_insulin = startsWith(drug_clean, "insulin")
n_metformin = sum(drug_clean == "metformin")
vitals_ex = "Temp=37.2; RR=16";
pieces_ex = split(vitals_ex, ["; ", "="])
values_ex = str2double(pieces_ex(2:2:end))
lengths_ex = [numel("Metformin"), strlength("Metformin"), numel('Metformin')]
%%
%[text] # Your turn
%[text] **L1.** `raw_sex` was typed by hand at three clinics. Clean it into `sex_tidy` (no spaces at the ends, all lower case) in one line. Then count the female patients in `n_female` (some are `"female"` and some just `"f"`: what do they all start with?).
raw_sex = ["  Male", "female ", "F", "m", " FEMALE", "male", "f "];
sex_tidy = NaN
n_female = NaN
%%
%[text] **L2.** `meds` is a medication list. Make `has_metformin`, a logical row that is `true` for every entry that mentions metformin in any capitalization. Then count how many entries end with a dose in `"mg"` in `n_with_dose`.
meds = ["Metformin 500 mg", "metformin 1000 mg", "INSULIN glargine", "Lisinopril 10 mg", "insulin lispro", "Atorvastatin 20mg"];
has_metformin = NaN
n_with_dose = NaN
%%
%[text] **L3.** A thermometer set up in another country writes decimal commas. Turn `temps_text` into the numbers 36.8, 37.1 and 38.4 in `temps_num` with `replace` and `str2double` (one line). Try `str2double(temps_text)` alone first and see what goes wrong.
temps_text = ["36,8", " 37.1", "38,4 "];
temps_num = NaN
%%
%[text] **L4.** A bedside monitor sends one line of text. Use `split` (with both delimiters at once) and `str2double` to get the four numbers, in order, as a **column** in `vital_values`. Then store the oxygen saturation alone in `spo2`.
monitor_line = "HR=72; SpO2=97; RR=16; Temp=36.9";
vital_values = NaN
spo2 = NaN
%%
%[text] **L5.** `sample_id` is a **character vector** (single quotes). Count its letters in `n_letters` and its spaces in `n_spaces`, with `isletter`, `isspace` and `sum`.
sample_id = 'BME-2027 pt 42';
n_letters = NaN
n_spaces = NaN
%%
%[text] ## M. Remembering between calls: persistent variables
%[text]
%[text] A function's workspace is wiped when it returns, so a normal variable cannot remember anything from one call to the next. A variable declared `persistent` keeps its value between calls of **that one function**. It starts as `[]` the very first time, so the usual pattern is to give it a starting value only when it is still empty:
%[text] `function n = hw8_counter()`
%[text] `%HW8_COUNTER Return how many times this function has been called.`
%[text] `persistent count`
%[text] `if isempty(count)`
%[text] `    count = 0;`
%[text] `end`
%[text] `count = count + 1;`
%[text] `n = count;`
%[text] `end`
%[text] `clear hw8_counter` (or `clear functions`) resets it, so the next call starts again at 1. Note that a plain `clear`, like the one at the top of this file, does **not** reset it. Unlike a `global` variable, which any function or script can see and change (and which this course advises you to avoid), a persistent variable is private: only the function that declares it can touch it.
%[text] A real use: a device driver that counts how many readings it has taken, or a function that loads a big data file only on its first call and keeps it for the next ones.
%[text] # Your turn
%[text] **M1.** Save the function above as `hw8_counter.m` in `assignments/HW8`. Before you run this section, predict the two numbers it prints: the value after four calls, and the value of the first call after `clear hw8_counter`.
M1_prediction = "";
if exist('hw8_counter', 'file')
    clear hw8_counter
    for call = 1:3
        hw8_counter();
    end
    count_after_four = hw8_counter()
    clear hw8_counter
    count_after_clear = hw8_counter()
else
    count_after_four = NaN
    count_after_clear = NaN
end
%%
%[text] ## N. How the cost of solving grows
%[text]
%[text] **Thread (linear systems):** in Homework 7.1 you wrote `gauss_solve`. Now time it against MATLAB's `A\b` as the system gets bigger.
%[text] **Counting the work.** Forward elimination has a loop over the n columns, inside it a loop over the rows below (up to n), and each row operation changes up to n numbers: three nested levels of about n each, roughly n^3/3 multiplications. We say its cost is **O(n^3)**, "order n cubed": doubling n multiplies the work by 2^3 = 8. Back substitution is only O(n^2), so for large n the elimination is what counts.
%[text] `A\b` uses the same method (elimination with partial pivoting), but in compiled, highly optimized library code, so it is much faster at every size even though its work also grows as n^3. A measured time is work plus overhead: your function also pays for every pass of its MATLAB loops (about n^2 of them), so for small n the measured growth is usually **less** than 8 and gets closer to it as n grows.
%[text] This section uses your `gauss_solve.m` from Homework 7.1 (`activate` puts the HW7 folder on the path). Each test matrix is random with n added on the diagonal, which keeps it well-conditioned (Homework 9 explains why that matters).
%[text] # Your turn
%[text] **N1.** Predict: if `gauss_solve` takes t seconds for a 100-by-100 system, about how many times t will it take for a 200-by-200 system?
N1_prediction = NaN;
%%
%[text] **N2.** The loop below builds a system for n = 50, 100 and 200 and stores the relative error of your solver against `A\b`. Replace the two `NaN`s in the loop with `timeit` calls (section C) that time `gauss_solve(A_sys, b_sys)` and `A_sys\b_sys`. Run it and look at the table and at `growth_100_to_200`, the measured growth from n = 100 to 200. How close was your prediction? (Your times will differ from your classmates'.)
%[text] Then answer from the results, with one line of code each:
%[text] - `backslash_faster_200`: is `A\b` faster than `gauss_solve` for n = 200? (a logical)
%[text] - `errors_small`: are all three relative errors below 1e-8? (a logical; use `all`) \
n_list = [50 100 200];
t_gauss = NaN(size(n_list));
t_backslash = NaN(size(n_list));
rel_err = NaN(size(n_list));
if exist('gauss_solve', 'file')
    rng(8);
    for m = 1:numel(n_list)
        n_sys = n_list(m);
        A_sys = rand(n_sys) + n_sys*eye(n_sys);
        b_sys = rand(n_sys, 1);
        t_gauss(m) = NaN;          % N2: time gauss_solve here
        t_backslash(m) = NaN;      % N2: time A_sys\b_sys here
        rel_err(m) = norm(gauss_solve(A_sys, b_sys) - A_sys\b_sys) / norm(A_sys\b_sys);
    end
end
times_table = table(n_list', t_gauss', t_backslash', rel_err', 'VariableNames', {'n', 't_gauss_s', 't_backslash_s', 'rel_error'})
growth_100_to_200 = t_gauss(3) / t_gauss(2)
backslash_faster_200 = NaN
errors_small = NaN
%%
%[text] ## Wrap up
%[text] **J1.** What was the most confusing part of this homework?
J1 = "";
%%
%[text] ## Check and submit
%[text] Press **Run** to run the whole file from top to bottom. The line below checks your answers and lists each one as correct, wrong or blank.
%[text] A few seconds after the run finishes, a PDF of it is saved in this week's homework folder, next to this file. Watch the Command Window for the "Saved" message. Fix what is wrong and press **Run** again as often as you like. Every run saves a new PDF, and each PDF ends with the history of all your runs. Upload the newest PDF to Canvas.
%[text] Upload your function files `hw8_quadratic.m` (your fixed copy) and `hw8_counter.m` to Canvas with the PDF, and your competition entry `hw8_entry.m` as described in section I.
%[text] **Grading:** 80% for completion (a full, honest attempt at every question) and 20% for correctness.
check_HW8_1
fprintf('done!!\n')

%[appendix]{"version":"1.0"}
%---
%[metadata:view]
%   data: {"layout":"inline","rightPanelPercent":40}
%---
