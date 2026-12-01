%[text] # Homework 2.1 - Variables, assignment and built-in functions
%[text] **Goal:** understand exactly what `=` does in MATLAB (it stores, copies or updates a value; it never means "these two things are equal forever"), then put variables to work with built-in math functions (rounding, remainders that wrap around, repeatable random numbers, primes and common multiples). Along the way you learn the rules for naming a variable, the constants MATLAB already knows (and how to break them by accident), and how to type very large and very small numbers.
%[text] **This homework is also your reading.** Each section has a short explanation and an example to run, followed by questions. Read the explanation and run the example before you answer.
%[text] **How to work:** click inside a section and press **Ctrl+Enter** (**Cmd+Enter** on a Mac) to run only that section. Replace every `NaN` with your own code and type written answers between the quotes `""`. Where a question says "predict", write your prediction **before** you run the section or read on. A wrong prediction costs nothing and teaches the most.
clear; close all; clc;
course_setup;   % finds your course folder and sets MATLAB up
%%
%[text] ## A. Variables and assignment
%[text] ### Read
%[text] A program has to remember values while it runs: a patient's weight, a running total, the result of a calculation. A **variable** is a named place in the computer's memory that holds one value. You choose the name, and MATLAB takes care of finding the memory.
%[text] You create a variable by giving it a value. The first time MATLAB sees a new name on the left of an `=`, it sets aside memory for that name and stores the value there. From then on the name is listed in the Workspace with its current value.
%[text] The line that does this is called an **assignment statement**, and it always has the form `variable = expression`. MATLAB handles it in the same order every time:
%[text] - First it works out the value of the expression on the right. The expression can be a number, another variable, or a calculation.
%[text] - Then it stores that value in the variable named on the left. \
%[text] Using a variable on the right side only reads its value. Reading does not change it.
%[text] Ending the statement with a semicolon hides the printed result. The assignment still happens.
%[text] ### Example
%[text] Run this section and watch the Workspace. Two names appear. `patient_age` is read to compute the second line, and it still holds 34 afterwards.
patient_age = 34;
age_next_year = patient_age + 1
%%
%[text] ### Your turn
%[text] **A1.** A patient is prescribed 250 mg of amoxicillin. Store that in `dose_mg` without printing it.
dose_mg = NaN;
%%
%[text] **A2.** Give `next_dose_mg` the current value of `dose_mg`. Use the variable, not the number, and let MATLAB print the result.
next_dose_mg = NaN
%%
%[text] **A3.** Look at the Workspace. Is `next_dose_mg` the same thing as `dose_mg`, or a separate copy? What in the Workspace tells you?
A3 = "";
%%
%[text] **A4.** In lecture we asked whether `y` and `Y` are the same variable. Type `Dose_mg` (capital D) in the Command Window and press Enter. What happens, and why?
A4 = "";
%%
%[text] ### Read
%[text] You can choose almost any name for a variable, but MATLAB has a few rules:
%[text] - A name starts with a letter.
%[text] - After the first letter it contains only letters, digits and underscores `_`. No spaces, hyphens or other symbols.
%[text] - Capital letters count, as A4 showed.
%[text] - It is not one of MATLAB's **keywords**, the words that belong to the language itself, such as `if`, `for`, `while`, `end` and `function`. \
%[text] A name that breaks a rule gives an error, and often a confusing one: MATLAB reads `drug-level = 5` as "drug minus level", for example. Two functions check a name for you. `isvarname("name")` gives 1 (true) when the text is a valid variable name and 0 (false) when it is not, and `iskeyword("word")` gives 1 when the word is a keyword.
%[text] ### Example
ok_name = isvarname("dose_mg")
bad_name = isvarname("dose mg")
for_is_keyword = iskeyword("for")
%%
%[text] **A5.** Predict which of these five names are valid: `heart_rate2`, `2nd_dose`, `end`, `drug-level`, `Dose_2nd`. Then check each one with `isvarname` and store the five results in a row vector, in that order.
A5_prediction = "";
valid_names = NaN
%%
%[text] **A6.** `end` starts with a letter and contains only letters, yet `isvarname` rejects it. Use `iskeyword` on it in the Command Window, then explain why it cannot be a variable name.
A6 = "";
%%
%[text] ## B. The equals sign does not mean "equals"
%[text] ### Read
%[text] In mathematics, `=` states a fact: the two sides are the same. In MATLAB, `=` is an instruction: work out the right side, then store the result in the variable on the left. It is called the **assignment operator**, and many programmers read it aloud as "gets". Some other languages write it as an arrow pointing left for exactly this reason.
%[text] Because the right side is worked out first, the same variable can appear on both sides. MATLAB reads the variable's current value, uses it in the calculation, and then overwrites the variable with the result. The old value is gone. This is how programs count, keep running totals and update measurements.
%[text] ### Example
%[text] The second line reads 4000, adds 500, and stores 4500 back into `steps`.
steps = 4000;
steps = steps + 500
%%
%[text] ### Your turn
%[text] **B1.** A cell culture starts with 1000 cells and doubles three times. Predict the final value of `cells`, then run the section.
B1_prediction = NaN;
cells = 1000;
cells = cells * 2;
cells = cells * 2;
cells = cells * 2;
cells
%%
%[text] **B2.** In algebra, `cells = cells * 2` is only true when cells is 0. In MATLAB it runs fine. Explain in your own words what MATLAB does, step by step, when it runs that line.
B2 = "";
%%
%[text] **B3.** An IV bag holds 1000 mL and 125 mL is infused every hour. Write one statement that lowers `bag_ml` by 125, with `bag_ml` on both sides of the `=`. Then repeat that statement so the section covers 3 hours in total.
bag_ml = 1000;
% write your statements below this line

bag_ml
%%
%[text] ## C. Assignment copies a value; it does not connect variables
%[text] When one variable is assigned to another, what exactly is passed along? This section starts with a prediction. Make it before you read the explanation underneath.
%[text] **C1.** Predict the final value of `drug_b_mg`, then run the section.
C1_prediction = NaN;
drug_a_mg = 5;
drug_b_mg = drug_a_mg;
drug_a_mg = 10;
drug_b_mg
%%
%[text] ### Read
%[text] The statement `drug_b_mg = drug_a_mg` copied the value that `drug_a_mg` held at that moment. After the copy, the two variables have nothing to do with each other. Changing one later does not touch the other.
%[text] This is the biggest difference from mathematics. In mathematics, b = a is a relationship that stays true. In MATLAB it is an action that happens once, when that line runs, and leaves no link behind.
%[text] MATLAB runs statements from top to bottom, one at a time, and each statement uses the values the variables hold at that moment. That is why the order of your statements matters.
%[text] ### Your turn
%[text] **C2.** In Homework 1.1 you changed the weight and the BMI changed too. Here `drug_a_mg` changed and `drug_b_mg` did not. What is the difference between the two situations?
C2 = "";
%%
%[text] **C3.** Order matters. Predict the final value of both variables, then run the section.
C3_systolic_prediction = NaN;
C3_diastolic_prediction = NaN;
systolic = 120;
diastolic = 80;
systolic = diastolic;
diastolic = diastolic + 10;
systolic
diastolic
%%
%[text] ## D. Swapping two values
%[text] ### Read
%[text] An assignment overwrites whatever the variable held before. Unless that old value was saved somewhere else first, it is gone for good. Exchanging the values of two variables is the classic place where this causes a bug.
%[text] ### Your turn
%[text] A technician typed two knee flexion angles into the wrong variables: the left knee should be 90 degrees and the right knee 135. The values need to be swapped.
%[text] **D1.** Here is a first attempt. Predict what each variable holds at the end, then run the section.
D1_left_prediction = NaN;
D1_right_prediction = NaN;
left_knee_deg = 135;
right_knee_deg = 90;
left_knee_deg = right_knee_deg;
right_knee_deg = left_knee_deg;
left_knee_deg
right_knee_deg
%%
%[text] **D2.** What went wrong? Which value was lost, and on which line did it disappear?
D2 = "";
%%
%[text] ### Read
%[text] Think of swapping the contents of two full glasses. You cannot do it with only the two glasses; you need a third, empty one. Pour the first glass into the spare, pour the second into the first, then pour the spare into the second.
%[text] A **temporary variable** is the spare glass. Copy one value into it before that value is overwritten, and use the saved copy at the end.
%[text] **D3.** Write a swap that works, using a third variable called `temp_deg`. It takes three statements.
left_knee_deg = 135;
right_knee_deg = 90;
% write your three statements below this line

left_knee_deg
right_knee_deg
%%
%[text] ## E. Building a calculation from several statements
%[text] ### Read
%[text] Most real calculations are easier to write, read and check as a chain of short statements, where each one stores an intermediate result in a well-named variable and the next one uses it. If the final answer looks wrong, you can look at each intermediate value in the Workspace and find the step that went wrong. One long line gives you nothing to inspect.
%[text] A good name says what the value is and what unit it is in, so `weight_kg` is better than `w`.
%[text] ### Example
%[text] Cardiac output is heart rate times stroke volume. The result is first computed in mL per minute, then converted to L per minute on its own line.
heart_rate_bpm = 72;
stroke_volume_ml = 70;
cardiac_output_ml_per_min = heart_rate_bpm * stroke_volume_ml;
cardiac_output_l_per_min = cardiac_output_ml_per_min / 1000
%%
%[text] ### Your turn
%[text] **E1.** Over one day a patient receives 1500 mL of IV fluid and drinks 800 mL. Compute the total from the two variables.
iv_ml = 1500;
oral_ml = 800;
total_intake_ml = NaN
%%
%[text] **E2.** A patient weighs 154 pounds and needs 15 mg of a drug per kg of body weight. The drug is supplied at 50 mg per mL. Work out the volume to give, one statement per line, with each line using the variable from the line before. One pound is 0.4536 kg.
weight_lb = 154;
weight_kg = NaN
drug_dose_mg = NaN
drug_volume_ml = NaN
%%
%[text] **E3.** A thermometer is known to read 0.4 degrees too low. Write one statement that updates `reading_c` to the corrected value. Use both variables, and do not create a new variable.
correction_c = 0.4;
reading_c = 38.1;
% write your statement below this line

reading_c
%%
%[text] ## F. Built-in functions
%[text] ### Read
%[text] A **function** is a named operation that MATLAB already knows how to carry out. You call a function by writing its name followed by its inputs in parentheses. It gives back a result, which you can store in a variable like any other value. When a function takes more than one input, the inputs are separated by commas.
%[text] Four functions turn a number with decimals into a rounder one:
%[text] - `round(x)` gives the nearest whole number.
%[text] - `round(x, n)` rounds to `n` decimal places.
%[text] - `ceil(x)` always rounds up to the next whole number.
%[text] - `floor(x)` always rounds down. \
%[text] ### Example
x = 7.386;
nearest = round(x)
two_places = round(x, 2)
rounded_up = ceil(x)
rounded_down = floor(x)
%%
%[text] ### Your turn
%[text] **F1.** The syringe is marked every 0.1 mL. Use `round` to round `drug_volume_ml` from E2 to one decimal place.
volume_rounded_ml = NaN
%%
%[text] **F2.** The drug comes in 10 mL vials. Use `ceil` to find how many vials must be opened to draw up `drug_volume_ml`, and `floor` to find how many of them are emptied completely.
vials_opened = NaN
vials_emptied = NaN
%%
%[text] ### Read
%[text] MATLAB has thousands of functions and nobody memorises them. Two commands look a function up for you: `help` and `doc`, each followed by the function's name.
%[text] **F3.** Type `help round` in the Command Window, then type `doc round`. What is the difference between `help` and `doc`? When would you use each?
F3 = "";
%%
%[text] ### Read
%[text] Angles can be measured in degrees or in radians, where a half turn is 180 degrees or pi radians. MATLAB has two families of trigonometric functions, and using the wrong one is one of the most common mistakes in engineering code:
%[text] - `sin`, `cos` and `tan` expect the angle in **radians**.
%[text] - `sind`, `cosd` and `tand` expect the angle in **degrees**.
%[text] - `deg2rad` and `rad2deg` convert an angle from one unit to the other.
%[text] - `pi` is built in, so you never need to type 3.14159. \
%[text] **F4.** Predict which of these three lines give exactly 0, then run the section.
F4_prediction = "";
sine_a = sin(180)
sine_b = sind(180)
sine_c = sin(pi)
%%
%[text] Why is `sine_a` nowhere near 0? And why do you think `sine_c` is tiny but not exactly 0? Answer before you read on.
F4 = "";
%%
%[text] ### Read
%[text] MATLAB prints very small and very large numbers in scientific notation: `1.2246e-16` means 1.2246 times 10 to the power of -16, which is 0.00000000000000012246.
%[text] A computer stores each number with about 16 significant digits. The digits of pi go on forever, so the stored value of `pi` is very slightly off, and results that should be exactly 0 can come out as something like `1e-16` instead. This is called **round-off error**. Treat a value that small as zero, and never test whether a calculated number is exactly equal to another.
%[text] Three more functions you will need below: `sqrt(x)` gives the square root, `abs(x)` gives the size of a number without its sign, and `sign(x)` gives 1 for a positive number, -1 for a negative number and 0 for zero.
%[text] **F5.** The third side of a triangle. A leg is bent so that the thigh (0.45 m) and the shank (0.42 m) meet at the knee with the angle stored in `right_knee_deg` from D3. The straight-line distance from hip to ankle is the third side of that triangle. For sides a and b with angle C between them, the third side is `sqrt(a^2 + b^2 - 2*a*b*cos(C))`. First convert the angle to radians with `deg2rad`, then compute the distance. You may use `cos` with radians or `cosd` with degrees.
thigh_m = 0.45;
shank_m = 0.42;
knee_rad = NaN
hip_to_ankle_m = NaN
%%
%[text] **F6.** A glucose meter reads 92 when the lab value is 100. Use `abs` to get the size of the error and `sign` to get its direction.
meter_error = 92 - 100;
error_size = NaN
error_direction = NaN
%%
%[text] What does the value of `error_direction` tell you about the meter?
F6 = "";
%%
%[text] ### Read
%[text] A few names have a value before you type anything. They are built-in functions with no inputs, so they act as constants:
%[text] - `pi` is 3.14159..., stored to about 16 digits.
%[text] - `eps` is about 2.2e-16, the gap between 1 and the next number MATLAB can store. It tells you how large round-off errors like the one in F4 can be.
%[text] - `Inf` is infinity, which is what dividing a non-zero number by 0 gives. `-Inf` exists too.
%[text] - `NaN` means "not a number", the result of an undefined calculation such as 0/0. It is also the placeholder in these homeworks: MATLAB can store it and print it, but it is not a real value.
%[text] - `i` and `j` are both the imaginary unit, the square root of -1. \
%[text] MATLAB lets you create a variable with one of these names, and it does not warn you. From then on the variable **shadows** (hides) the built-in one: every line that uses the name gets your value instead. That is one reason why code that works with complex numbers counts its loops with `k` or `ii` instead of `i`. `clear name` deletes the variable, and the built-in name works again.
%[text] ### Example
infinite = 1/0
undefined = 0/0
smallest_gap = eps
imaginary = sqrt(-1)
%%
%[text] **F7.** Someone set `pi` to 3 to "keep things simple". A later line uses it to compute the area of a round skin lesion with a radius of 3 mm. Predict the value of `lesion_area_bad_mm2`, then run the section. After `clear pi` has brought back the built-in value, compute the correct area with the same formula, `pi * radius_mm^2`.
F7_prediction = NaN;
pi = 3;
radius_mm = 3;
lesion_area_bad_mm2 = pi * radius_mm^2
clear pi      % deletes the variable called pi, so the built-in pi is back
lesion_area_mm2 = NaN
%%
%[text] ### Read
%[text] Very large and very small numbers are typed in **scientific notation**, with the letter `e` meaning "times 10 to the power of". `2.5e-3` is 2.5 x 10^-3, which is 0.0025, and `6.02e23` is 6.02 x 10^23. There is no space inside the number, and this `e` has nothing to do with the number e = 2.718... (that one is `exp(1)`).
%[text] When MATLAB prints a number, it chooses the layout. A number of ordinary size is shown with up to 4 decimals; a very large or very small one is shown in scientific notation, such as `6.0200e+23`. The stored value is the same either way; only the display changes. `format long` shows about 15 digits, and `format short` goes back to the default.
%[text] ### Example
small_dose_mg = 2.5e-3
avogadro = 6.02e23
format long
pi_long = pi
format short
%%
%[text] **F8.** A daily vitamin B12 tablet contains 2.5e-3 mg of cyanocobalamin, whose molar mass is 1355 g/mol. How many molecules is that? Convert the dose to grams (1 g = 1000 mg), divide by the molar mass to get moles, then multiply by Avogadro's number, 6.02e23. Type the numbers in scientific notation, and look at how MATLAB prints the answer.
b12_molecules = NaN
%%
%[text] ### Read
%[text] `round`, `ceil` and `floor` have a fourth relative, `fix(x)`, which simply cuts off the decimals. That always moves the number **toward zero**. For a positive number `fix` gives the same answer as `floor`; for a negative number it gives the same answer as `ceil`, because for a negative number "toward zero" means up. On negative numbers the four functions can give different answers, so think about which one you mean whenever a value can drop below zero, such as a change from a baseline or a measurement error.
%[text] ### Example
neg_value = -4.5;
neg_rounded = [round(neg_value) ceil(neg_value) floor(neg_value) fix(neg_value)]
%%
%[text] **F9.** During a long operation a patient's core temperature changed by -2.6 degrees C. Store `floor`, `ceil`, `round` and `fix` of `temp_change_c` in one row vector, in that order. Which two of the four agree with each other?
temp_change_c = -2.6;
change_rounded = NaN
%%
%[text] ### Read
%[text] `rem(a, b)` gives the **remainder** left over when `a` is divided by `b`: `rem(17, 5)` is 2, because 17 is 3 fives plus 2. `mod(a, b)` gives the same answer as long as both numbers are positive. The two differ when `a` is negative:
%[text] - `rem` keeps the sign of `a`, so `rem(-7, 3)` is -1.
%[text] - `mod` always lands between 0 and `b` (for a positive `b`), so `mod(-7, 3)` is 2. \
%[text] That makes `mod` the right tool for anything that **wraps around**: the hours of a 24-hour clock, an angle that must stay between 0 and 360 degrees, the days of a week. Counting 7 back from 0 on a 3-step wheel lands on 2, not on -1.
%[text] ### Example
rem_positive = rem(17, 5)
mod_positive = mod(17, 5)
rem_negative = rem(-7, 3)
mod_negative = mod(-7, 3)
angle_wrapped_deg = mod(370, 360)
%%
%[text] **F10.** An antibiotic dose was given 27 hours before 06:00 this morning. On a 24-hour clock, the hour of that dose is `6 - 27` wrapped to the range 0 to 23. Compute it once with `rem` and once with `mod`. Only one of the two is a real clock hour.
hour_rem = NaN
hour_mod = NaN
%%
%[text] ### Read
%[text] Simulations, games and study designs need **random numbers**. Three functions make them:
%[text] - `rand(m, n)` gives an m-by-n array of decimals spread evenly between 0 and 1.
%[text] - `randi([a b], m, n)` gives an m-by-n array of whole numbers from `a` to `b`, each one equally likely.
%[text] - `randn(m, n)` gives numbers from the bell-shaped normal distribution with a mean of 0 and a standard deviation of 1. \
%[text] Careful: with a single input, `rand(4)` makes a 4-by-4 **matrix**. Ask for a row with `rand(1, 4)`.
%[text] A computer does not roll dice. It calculates its "random" numbers from a starting value called the **seed**. `rng(seed)` sets the seed, and after the same `rng` call the same functions give the same numbers every time you run the code. That is what makes a simulation repeatable: you, a classmate and the checker all get the same numbers. Leave the `rng` line out and every run gives new numbers.
%[text] ### Example
%[text] Run this section twice. The numbers do not change, because `rng(1)` restarts the generator each time.
rng(1);
uniform_example = rand(1, 3)
dice_example = randi([1 6], 1, 5)
normal_example = randn(1, 3)
%%
%[text] **F11.** A quality audit picks 4 patient files at random from a ward list numbered 1 to 120. The `rng(3)` line is given; on the line after it, use `randi` to make a 1-by-4 row of file numbers. (`randi` can pick the same number twice. `randperm(120, 4)` never repeats a number, but use `randi` here.)
rng(3);
audit_files = NaN
%%
%[text] ### Read
%[text] A few functions work with whole numbers:
%[text] - `isprime(n)` gives 1 (true) when `n` is a prime number and 0 when it is not. `primes(n)` lists every prime up to `n`.
%[text] - `gcd(a, b)` is the **greatest common divisor**, the largest whole number that divides both `a` and `b`.
%[text] - `lcm(a, b)` is the **least common multiple**, the smallest number that both `a` and `b` divide into. \
%[text] ### Example
seven_is_prime = isprime(7)
primes_to_20 = primes(20)
common_divisor = gcd(40, 60)      % 40 mg and 60 mg tablets can both be made from 20 mg pieces
common_multiple = lcm(4, 10)      % events every 4 days and every 10 days meet every 20 days
%%
%[text] **F12.** A patient takes one drug every 6 hours and a second drug every 8 hours, and both were first given at midnight. Use `lcm` to find after how many hours the two drugs are next due at the same time.
doses_coincide_h = NaN
%%
%[text] ### Read
%[text] `exp(x)` gives e to the power x (e = 2.718...). After an IV injection the body clears a drug at a rate proportional to how much is left, so the blood concentration falls exponentially: C(t) = (dose / V) e^(-k t), where V is the volume the drug spreads into (L) and k is the elimination rate (per hour).
%[text] **Thread (drug dosing):** this drug model comes back all semester. Here you compute one concentration at one time; in Homework 3.1 you compute a whole curve, and by Homework 12.1 you design a dosing schedule with it.
%[text] **F13.** A patient receives 500 mg of an antibiotic as an IV injection. It spreads into 40 L and is eliminated at k = 0.173 per hour. Use `exp` and the three given variables to compute the concentration (mg/L) 6 hours after the injection.
pk_dose_mg = 500;
V_L = 40;
k_per_h = 0.173;
C_6h = NaN
%%
%[text] ## G. Reading error messages
%[text] ### Read
%[text] An error message is MATLAB telling you which line it could not carry out, and why. Read the message itself before you change anything; it usually names the exact problem.
%[text] The message you will see most often is "Unrecognized function or variable". It means MATLAB met a name it does not know. Either the name is misspelled, or its capital letters are wrong, or the variable has not been given a value yet.
%[text] ### Your turn
%[text] Every line below is broken on purpose. Work through them one at a time: delete the `%` at the start of a line, run the section, read the red error message, then fix the line so that it runs. Only then move on to the next line.
% 72 = resting_rate_bpm;
% tablets = tablets + 1;
% output_ml = iv_ml - urine_ml;
% knee_sine = Sind(right_knee_deg);
%%
%[text] **G1.** Two of these errors have the same cause. Which two, and what is the cause?
G1 = "";
%%
%[text] ## H. Wrap up
%[text] **H1.** What was the most confusing part of this homework?
H1 = "";
%[text] **H2.** About how many minutes did it take you?
minutes_spent = NaN;
%%
%[text] ## Check and submit
%[text] Press **Run** to run the whole file from top to bottom. The line below checks your answers and lists each one as correct, wrong or blank.
%[text] A few seconds after the run finishes, a PDF of it is saved in this week's homework folder, next to this file. Watch the Command Window for the "Saved" message. Fix what is wrong and press **Run** again as often as you like. Every run saves a new PDF, and each PDF ends with the history of all your runs. Upload the newest PDF to Canvas.
%[text] **Grading:** 80% for completion (a full, honest attempt at every question) and 20% for correctness.
check_HW2_1

%[appendix]{"version":"1.0"}
%---
%[metadata:view]
%   data: {"layout":"onright","rightPanelPercent":40}
%---
