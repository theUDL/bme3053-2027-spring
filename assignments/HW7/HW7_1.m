%[text] # Homework 7.1 - Cell arrays, structs, tables and multi-function programs
%[text] Real biomedical data never comes as one tidy matrix of numbers. A patient record mixes text (a name, a diagnosis), single numbers (age) and whole series (every heart rate taken overnight). This week you meet MATLAB's three containers for mixed data, use them on a dataset of 120 clinic patients, and then build a small program out of several functions that you test with `assert`.
%[text] **Goal:** build and index cell arrays and structs, read a CSV file into a table and summarize it by group (and with median, mode, variance, statistics along a dimension and running totals), draw bar graphs, histograms, box charts and scatter plots (with the correlation coefficient), and write, connect and test your own function files, including a linear-system solver (Gaussian elimination with partial pivoting) checked against `A\b`.
%[text] **Accompaniment:** Lecture 8.1 (Data containers: cell arrays, structs and tables) and Lecture 8.2 (Functions and class applications). Everything you need to read is in this file.
%[text] **How to work:** each section has a short explanation and an example to run, followed by questions. Click inside a section and press **Ctrl+Enter** (**Cmd+Enter** on a Mac) to run only that section. Replace every `NaN` with your own code and type written answers between the quotes `""`. Where a question says "predict", write your prediction **before** you run the section or read on. This is a week-long assignment, so do a few sections at a time.
%[text] Remember to save your progress as you go!
% Ignore this: it is just code that sets up MATLAB for your homework. Run it every time you start working on your homework.
clear; close all; clc;
course_setup;   % finds your course folder and sets MATLAB up
%%
%[text] # Part A. Containers for mixed data
%[text] ## A. Cell arrays
%[text]
%[text] A numeric array holds numbers of one type, and every row must be the same length. A **cell array** is a multi-dimensional data structure that can include **multiple data types**. Each element is a **cell**, a small box that can hold anything: text, a number, a whole vector, even another cell array.
%[text] - Build one with **curly braces**: `c = {'Joe Bloggs', [76 80 95], 4.3}`.
%[text] - `cell(2, 3)` makes a 2-by-3 cell array of empty cells, ready to fill (preallocation, like `zeros`). \
%[text] There are two ways to index a cell array, and mixing them up is the most common mistake this week:
%[text] - **Round brackets** `c(2)` pick out **cells**. The result is still a cell array, a box with the value still inside.
%[text] - **Curly braces** `c{2}` open the box and hand you **the contents**: here, the vector itself. \
%[text] Once you have the contents you can keep indexing them: `c{2}(3)` is the third number of the vector in cell 2. The same rule works on the left of `=`: `c{2} = [70 71]` puts a new value in the box, and `c(2) = []` deletes the box altogether.
%[text] You will meet cell arrays most often holding text. A list of names of different lengths cannot be a `char` matrix (every row would need the same number of characters), so MATLAB stores it as a **cell array of character vectors**. That is exactly what `readtable` gives you for a text column, as you will see in section C.
%[text] ### Example
patient1 = {'Joe Bloggs', [76 80 95 110 84 70], 4.3}
box = patient1(2)
inside = patient1{2}
class_of_box = class(box)
class_of_inside = class(inside)
fourth_rate = patient1{2}(4)
%%
%[text] # Your turn
%[text] **A1.** A second patient, Zhang San, had the heart rates 60, 61, 58, 59, 60, 66 and 64 bpm and a cholesterol of 7.0 mmol/L. Store the name (as `'Zhang San'`), the vector of heart rates and the cholesterol in a 1-by-3 cell array `patient2`, in that order.
patient2 = NaN
%%
%[text] **A2.** Predict the class of `patient2(1)` and of `patient2{1}`. Then use `class` to check.
A2_prediction = "";
class_round = NaN
class_curly = NaN
%%
%[text] **A3.** Use curly braces to get Zhang San's heart rates out of `patient2` and find their mean.
zhang_mean_hr = NaN
%%
%[text] **A4.** `organs` lists five organs. Work on the copy `organs_fixed`: replace `'Liver'` with `'Brain'`. Then make a second copy, `organs_short`, from `organs_fixed` and **delete** the `'Kidney'` cell from it. (Which kind of bracket replaces the contents of a cell, and which kind removes the whole cell?)
organs = {'Heart', 'Lung', 'Liver', 'Kidney', 'Pancreas'};
organs_fixed = organs;
% A4: edit the code between these lines: replace Liver with Brain
% ------------------------------------------- %

% ------------------------------------------- %
organs_short = organs_fixed;
% A4: edit the code between these lines: delete Kidney from organs_short
% ------------------------------------------- %

% ------------------------------------------- %
organs_fixed
organs_short
%%
%[text] **A5.** Write a `for` loop that stores the number of characters in each organ name of `organs` (the original list) in `name_lengths`, a row with one number per organ. Preallocate it with `zeros` first. (`length` of a character vector is its number of characters.)
%[text] `cellfun` does the same job in one line: it calls a function on the contents of every cell. Once your loop works, compare it with `cellfun(@length, organs)`, using the function handles you met last week.
name_lengths = NaN;
% A5: edit the code between these lines (use as many lines as you need)
% ------------------------------------------- %

% ------------------------------------------- %
name_lengths
%%
%[text] **A6.** An ECG was recorded from three patients for different lengths of time, so the three recordings have 5000, 7200 and 3600 samples. Why can these not be the rows of one numeric matrix, and why does a cell array work?
A6 = "";
%%
%[text] ## B. Structures
%[text]
%[text] In a cell array you have to remember that cell 2 is the heart rates and cell 3 the cholesterol. A **structure** (struct) gives each piece a **name** instead. Each named piece is a **field**, and you reach it with a dot: `pt.age`.
%[text] - Assigning to a field that does not exist yet creates it: `pt.bmi = 24.1`. That is also how a struct is born: `pt.name = 'Ana'` makes `pt` if there is no `pt`.
%[text] - `struct('name', 'Ana', 'age', 54)` builds one in a single line from name and value pairs.
%[text] - `fieldnames(pt)` lists the field names (as a cell array of text), `isfield(pt, 'age')` asks whether a field exists, and `rmfield(pt, 'age')` removes one. \
%[text] You met a struct last week as a way to return several results from one function. Here it is the record of one patient.
%[text] ### Struct arrays
%[text] Several structs with the **same fields** can be joined into a **struct array**: `ward(2).name` is the name of the second patient. Two tricks collect one field from every element:
%[text] - `[ward.hr]` puts every `hr` into one numeric row (when each one is a number).
%[text] - `{ward.name}` puts every `name` into one cell array (use this for text). \
%[text] Careful: `struct('name', {'Kim', 'Patel'})`, with the values inside **curly braces**, builds a 1-by-2 struct array, one element per cell. The example uses that on purpose.
%[text] ### Example
carbon = struct('name', 'carbon', 'symbol', 'C', 'atomicNumber', 6)
carbon.mass = 12.011;
helium = struct('name', 'helium', 'symbol', 'He', 'atomicNumber', 2, 'mass', 4.003);
elements = [helium carbon];
second_name = elements(2).name
all_numbers = [elements.atomicNumber]
all_symbols = {elements.symbol}
%%
%[text] # Your turn
%[text] **B1.** Make a struct `pt` for Ana Ruiz, age 54, who weighs 68 kg and is 1.62 m tall. Use the field names `name`, `age`, `weight_kg` and `height_m`. Then add a fifth field, `bmi`, calculated from the other fields (BMI is mass in kg divided by height in m squared).
pt = NaN
%%
%[text] **B2.** How many fields does `pt` have? Use `fieldnames`, then `numel`. Then use `isfield` to ask whether `pt` has a field called `glucose`.
n_fields = NaN
has_glucose = NaN
%%
%[text] **B3.** The ward struct array below holds three patients. A fourth patient, Diaz, arrives with a heart rate of 115 bpm and a temperature of 38.9 degrees C. Work on the copy `ward_full` and add Diaz as element 4 (three assignment lines, one per field).
ward = struct('name', {'Kim', 'Patel', 'Okafor'}, 'hr', {72, 108, 95}, 'temp_c', {36.9, 38.4, 37.2});
ward_full = ward;
% B3: edit the code between these lines: add Diaz
% ------------------------------------------- %

% ------------------------------------------- %
size_of_ward = size(ward_full)
%%
%[text] **B4.** Collect every heart rate in `ward_full` into one row with square brackets, then find the mean.
all_hr = NaN
mean_ward_hr = NaN
%%
%[text] **B5.** Use logical indexing on the struct array to keep only the patients with a temperature above 38 degrees C, then collect their names with curly braces. `febrile_names` should be a cell array of names.
febrile_names = NaN
%%
%[text] **B6.** A cell array and a struct can both hold Ana's record. Give one reason the struct is the better choice here.
B6 = "";
%%
%[text] ## C. Tables
%[text]
%[text] A **table** is the container for a dataset: each **row** is one observation (a patient) and each **column** is one **variable** (age, heart rate, ...). Every column has its own name and its own type, so text and numbers sit side by side, like a spreadsheet.
%[text] - `readtable(file)` reads a CSV or Excel file into a table, using the first line as the variable names.
%[text] - `head(T)` shows the first 8 rows. `height(T)` is the number of rows, `width(T)` the number of variables, and `T.Properties.VariableNames` lists the names.
%[text] - **Dot access** gives one whole column as an ordinary array: `T.age` is a column vector, so `mean(T.age)` just works.
%[text] - `T.new_name = ...` adds a new variable (one value per row).
%[text] - `T(rows, :)` keeps some rows and is still a table. `T{rows, vars}` gives the values as an array. That is the same round-bracket and curly-brace idea as cell arrays.
%[text] - `summary(T)` prints the type, missing count and basic statistics of every variable. `sortrows(T, 'age', 'descend')` sorts the rows by one variable.
%[text] - `table(a, b, 'VariableNames', {'time', 'temp'})` builds a table from **column** vectors of the same length. \
%[text] **Missing values.** An empty cell in the CSV file becomes `NaN`. `mean`, `std` and `sum` give `NaN` if any value is `NaN`, so add `'omitnan'`: `mean(T.glucose_mgdL, 'omitnan')`. `max` and `min` skip `NaN` on their own.
%[text] The file `patients.csv` (in the course's `data/HW7` folder) holds 120 patients seen at a diabetes screening clinic: an id, age, sex, group (`control`, `prediabetes` or `type2` diabetes), height, weight, heart rate, blood pressure, fasting glucose and whether they smoke (1) or not (0).
%[text] These patients are not real: the file is **synthetic** data, made up by a program with realistic values, so no one's private health information is used.
%[text] ### Example
data_file = fullfile('data', 'HW7', 'patients.csv');
patients = readtable(data_file);
head(patients)
youngest = min(patients.age)
first_patient = patients(1, :)
first_three_ages = patients{1:3, 'age'}
%%
%[text] # Your turn
%[text] **C1.** How many patients (rows) and how many variables (columns) does the table have?
n_patients = NaN
n_variables = NaN
%%
%[text] **C2.** What class is the `group` column? Use `class` on it.
group_class = NaN
%%
%[text] That is the cell array of character vectors from section A. For a column that holds a few labels used over and over, MATLAB has a better type, **categorical**: it knows the list of possible values (`categories`) and lets you compare with `==`. The next lines convert two columns. Run them before going on.
patients.group = categorical(patients.group);
patients.sex = categorical(patients.sex);
groups = categories(patients.group)
n_type2 = sum(patients.group == 'type2')
%%
%[text] **C3.** Find the largest systolic pressure, the mean fasting glucose (watch out for missing values) and the number of patients whose glucose is missing (`isnan`, then `sum`).
max_systolic = NaN
mean_glucose = NaN
n_missing_glucose = NaN
%%
%[text] **C4.** Work on the copy `pts`. Add two variables to it: `bmi` (height is in **cm** in this file) and `map_mmHg`, the mean arterial pressure, (systolic + 2 diastolic) / 3. Use element-by-element operators.
pts = patients;
% C4: edit the code between these lines: add pts.bmi and pts.map_mmHg
% ------------------------------------------- %

% ------------------------------------------- %
head(pts, 3)
%%
%[text] **C5.** Keep only the rows of patients aged **65 or older** in a new table `older` (logical indexing on the rows, all the columns). How many are there?
older = NaN
n_older = NaN
%%
%[text] **C6.** Sort `patients` by weight, heaviest first, and store the result in `by_weight`. Then store the ids of the three heaviest patients in `top3_ids`.
by_weight = NaN;
top3_ids = NaN
%%
%[text] **C7.** A nurse recorded a feverish patient's temperature every 2 hours. Build a table `fever_log` with the variables `time_hr` and `temp_c`. The two vectors are **rows**, and `table` needs **columns**.
time_hr = 0:2:10;
temp_c = [38.9 39.2 38.6 38.1 37.6 37.2];
fever_log = NaN
%%
%[text] ### Statistics by group
%[text] The question a clinic asks most often is "how does this differ between groups?" There are two ways to answer it.
%[text] **By hand, with a loop.** `groups` (made above) is a cell array of the group names. Loop over it, pick out each group's rows with a logical test, and calculate:
%[text] `for k = 1:numel(groups)`
%[text] `    in_group = patients.group == groups{k};`
%[text] `    value(k) = mean(patients.age(in_group));`
%[text] `end`
%[text] **With `groupsummary`.** `groupsummary(T, 'group', 'mean', 'age')` does the whole loop for you and returns a table with one row per group, a `GroupCount` column and a `mean_age` column. Other methods include `'median'`, `'std'`, `'min'` and `'max'`, and you can give several at once: `{'mean', 'std'}`. It skips missing values on its own.
%[text] ### Example
age_by_group = groupsummary(patients, 'group', {'mean', 'std'}, 'age')
%%
%[text] **C8.** Write the loop yourself: store the mean fasting glucose of each group in `glucose_by_group`, a **column** with one value per group, in the order of `groups`. Preallocate it with `zeros(numel(groups), 1)` and remember the missing glucose values.
glucose_by_group = NaN;
% C8: edit the code between these lines (use as many lines as you need)
% ------------------------------------------- %

% ------------------------------------------- %
glucose_by_group
%%
%[text] **C9.** Now get the same means with `groupsummary` and store the table in `glucose_table`. Then use `groupsummary` again for the **median** systolic pressure of each group, in `systolic_table`.
glucose_table = NaN
systolic_table = NaN
%%
%[text] ## D. Graphs of statistics
%[text]
%[text] Three graphs come up again and again for this kind of data:
%[text] - `bar(x, y)` draws one bar per value: good for one summary number (a mean, a count) per group. When `x` is categorical, the group names appear under the bars: `bar(categorical(groups), values)`.
%[text] - `histogram(x, nbins)` shows how one variable is **distributed**: it counts how many values fall in each bin.
%[text] - `boxchart(group, y)` draws one **box plot** per group. The line in the box is the median, the box covers the middle half of the data (from the 25th to the 75th percentile), the whiskers reach the rest of the data and single dots are outliers. \
%[text] Title and axis labels (with units) work exactly as with `plot`.
%[text] ### Example
clf
histogram(patients.height_cm, 12)
title('Height of the clinic patients')
xlabel('Height (cm)')
ylabel('Number of patients')
%%
%[text] # Your turn
%[text] **D1.** Draw a bar graph of `glucose_by_group` (from C8) with the group names under the bars. Add a title and label the y axis with units. The last lines count the bar series (should be 1) and look for the title and y label (two 1s).
clf
% D1: edit the code between these lines (use as many lines as you need)
% ------------------------------------------- %

% ------------------------------------------- %
ax = gca;
d1_bars = numel(findobj(ax, 'Type', 'bar'))
d1_title_ylabel = [~isempty(ax.Title.String), ~isempty(ax.YLabel.String)]
%%
%[text] **D2.** Draw a histogram of the patients' ages with **10** bins, with a title and both axis labels. The last line prints the number of bins it finds.
clf
% D2: edit the code between these lines (use as many lines as you need)
% ------------------------------------------- %

% ------------------------------------------- %
h_found = findobj(gca, 'Type', 'histogram');
d2_bins = sum(arrayfun(@(h) h.NumBins, h_found))
%%
%[text] **D3.** Draw a box chart of systolic pressure for each group (`patients.group` as the first input). Add a title and a y label with units. The last line counts the box charts and should print 1 (one box chart object draws all three boxes).
clf
% D3: edit the code between these lines (use as many lines as you need)
% ------------------------------------------- %

% ------------------------------------------- %
d3_boxcharts = numel(findobj(gca, 'Type', 'boxchart'))
%%
%[text] **D4.** Look at your box chart. Which group has the highest median systolic pressure, and does that fit with what your bar graph showed about glucose?
D4 = "";
%%
%[text] ### Scatter plots: does one variable rise with another?
%[text] Bar graphs, histograms and box charts each look at **one** measurement. To ask whether two measurements go together (do older patients have higher blood pressure?), draw a **scatter plot**: one dot per patient, one variable on each axis.
%[text] - `scatter(x, y)` draws a dot at every pair `(x(k), y(k))`. A third input sets the marker size (`scatter(x, y, 20)`), and `'filled'` fills the dots. A pair with a `NaN` in it is simply not drawn.
%[text] - To show a group, draw each group with its **own** `scatter` call after `hold on`. MATLAB gives each call a new color (or set one with a fourth input such as `'r'`). Pass `'DisplayName', name` to each call and `legend` will label the groups for you. End with `hold off`.
%[text] - `corrcoef(x, y)` gives the **correlation coefficient** r in its off-diagonal element: `R = corrcoef(x, y); r = R(1, 2)`. r runs from -1 (one goes down as the other goes up, along a straight line) through 0 (no straight-line relation) to 1. Remove the missing values first: a single `NaN` makes r `NaN`. \
%[text] ### Example
%[text] Weight against height, smokers and non-smokers in different colors:
clf
hold on
scatter(patients.height_cm(patients.smoker == 0), patients.weight_kg(patients.smoker == 0), 20, 'filled', 'DisplayName', 'non-smoker')
scatter(patients.height_cm(patients.smoker == 1), patients.weight_kg(patients.smoker == 1), 20, 'filled', 'DisplayName', 'smoker')
hold off
legend('Location', 'northwest')
xlabel('Height (cm)')
ylabel('Weight (kg)')
title('Weight against height')
both_known = ~isnan(patients.height_cm) & ~isnan(patients.weight_kg);
R_ex = corrcoef(patients.height_cm(both_known), patients.weight_kg(both_known));
r_height_weight = R_ex(1, 2)
%%
%[text] **D5.** Draw systolic pressure (y axis) against age (x axis) with one `scatter` call per group (`control`, `prediabetes`, `type2`), each with its `'DisplayName'`, then a legend, axis labels with units and a title. The last lines count the scatter objects (should be 3) and check for a legend (1).
clf
% D5: edit the code between these lines (use as many lines as you need)
% ------------------------------------------- %

% ------------------------------------------- %
d5_scatters = numel(findobj(gca, 'Type', 'scatter'))
d5_legend = ~isempty(findobj(gcf, 'Type', 'legend'))
%%
%[text] **D6.** How many patients have **both** an age and a systolic pressure (those are the dots in D5)? Then find the correlation coefficient r between age and systolic pressure for those patients, rounded to 2 decimals (`round(r, 2)`).
n_age_systolic = NaN
r_age_systolic = NaN
%%
%[text] ## E. Choosing a container
%[text]
%[text] - **Numeric array:** many numbers of one kind, in a regular grid.
%[text] - **Cell array:** a list of things of different types or different sizes, reached by position.
%[text] - **Struct:** one record whose pieces have names. A struct array: several records with the same fields.
%[text] - **Table:** a dataset, many observations of the same named variables. The best choice whenever you would otherwise open a spreadsheet. \
%[text] # Your turn
%[text] Answer each with one word: `cell`, `struct` or `table`.
%[text] **E1.** The same 9 measurements for each of 2000 participants in a study.
E1 = "";
%[text] **E2.** The settings of one infusion pump: its model name, serial number, flow rate and a list of allowed drugs.
E2 = "";
%[text] **E3.** Five EEG recordings that each have a different number of samples.
E3 = "";
%%
%[text] ### More statistics on the patient table
%[text] Before leaving Part A, a few more ways to summarize a column or a numeric matrix.
%[text] - `median(x)` is the middle value once the values are sorted: half are below it and half above. A few wild values (such as a heart rate of 720 bpm typed by mistake) can drag the mean a long way, but they hardly move the median.
%[text] - `mode(x)` is the value that occurs most often (the smallest one if there is a tie). It is useful for whole numbers and labels, less so for measurements with decimals, where every value may be different.
%[text] - `var(x)` is the **variance**, the square of the standard deviation: `var(x)` equals `std(x)^2`. \
%[text] `median` and `var` take `'omitnan'` just like `mean`; `mode` skips `NaN` on its own.
%[text] **Along a dimension.** On a matrix, `mean(M)` works **down each column** and gives one value per column. That is dimension 1, and `mean(M, 1)` says so explicitly. `mean(M, 2)` works **across each row** instead and gives one value per row. `sum`, `median`, `max`, `min` and the others accept the dimension too (for `std` and `var` it is the third input: `std(M, 0, 2)`). `T{:, {'a', 'b'}}` turns two table columns into a numeric matrix with one row per patient.
%[text] **Running totals.** `cumsum(v)` is the cumulative sum: element k is the sum of the first k elements of `v`. It is how a fluid balance chart or a total dose so far is kept.
%[text] ### Example
readings_ex = [1 2 3; 4 5 6];
column_means = mean(readings_ex, 1)
row_means = mean(readings_ex, 2)
middle_ex = median([3 1 100 2 4])
most_common_ex = mode([2 3 3 5 3 2])
spread_ex = var([2 4 4 4 5 5 7 9])
running_total_ex = cumsum([2 0 5 1])
%%
%[text] # Your turn
%[text] **E4.** Find the median fasting glucose of all the patients and its variance. Watch out for the missing values.
median_glucose = NaN
var_glucose = NaN
%%
%[text] **E5.** The line below puts the systolic and diastolic pressures into a 120-by-2 matrix, one row per patient. Use `mean` along the right dimension to get a 1-by-2 row: the mean systolic and the mean diastolic pressure of the clinic. Two rows have missing pressures.
pressure_pairs = patients{:, {'systolic_mmHg', 'diastolic_mmHg'}};
pressure_means = NaN
%%
%[text] **E6.** A patient's oral fluid intake (mL) was charted every 2 hours over a 12-hour shift. Use `cumsum` to get the total intake so far at the end of each 2-hour period.
intake_2h_ml = [250 180 0 300 220 150];
intake_so_far_ml = NaN
%%
%[text] ### Sorting one column and keeping track of the rows
%[text] `sort` can hand back a second output: `[sorted, idx] = sort(x, 'descend')`. `sorted` holds the values in order, and `idx` holds **where each one came from**: `sorted(1)` is `x(idx(1))`. Use `idx` to pick the matching elements out of any other column of the same length, such as the patient IDs. (`sortrows(T, 'age', 'descend')`, from C6, does the same thing for a whole table at once: it reorders every column together.)
%[text] One catch: in descending order, `sort` puts `NaN` values **first**. Add `'MissingPlacement', 'last'` to send them to the end: `sort(x, 'descend', 'MissingPlacement', 'last')`. `sortrows` takes the same option.
%[text] ### Example
doses_ex = [20 NaN 50 10];
names_ex = ["A" "B" "C" "D"];
[doses_sorted_ex, idx_ex] = sort(doses_ex, 'descend', 'MissingPlacement', 'last')
names_in_order_ex = names_ex(idx_ex)
%%
%[text] **E7.** Sort the systolic pressures of `patients` from highest to lowest (two are missing, so keep the `NaN` values at the end) and keep the index output. Store the three highest pressures in `top3_systolic` and the IDs of those three patients, taken from `patients.patient_id` with the index, in `top3_systolic_ids`.
top3_systolic = NaN
top3_systolic_ids = NaN
%%
%[text] # Part B. A multi-function program, tested with assert
%[text] ## F. Building and testing a small program
%[text]
%[text] Real programs are not one long script. They are a short **main script** that calls several **functions**, each with one clear job. For this clinic data the program is: **load** the file, **clean** it, **calculate** a new measure, **summarize** it. Each step is a function file, so it can be written, tested and fixed on its own, and reused next time.
%[text] A reminder of the rules from last week:
%[text] - The first line of a function file is `function out = name(in1, in2)`, and the file must be saved as `name.m`.
%[text] - A function has its own workspace. It sees only its inputs and gives back only its outputs.
%[text] - The comment lines straight after the `function` line are its help text: `help name` prints them. \
%[text] ### Checking the inputs
%[text] A function cannot know who will call it or with what. A good function checks its inputs and stops with a clear message when they make no sense, instead of quietly returning nonsense:
%[text] `if any(systolic < diastolic)`
%[text] `    error('hw7:badPressure', 'Systolic pressure must be at least the diastolic pressure.');`
%[text] `end`
%[text] The first input of `error` is an **identifier** (`component:problem`). The program that called the function can use it to tell which error happened.
%[text] ### Testing with assert
%[text] `assert(condition, message)` does nothing when the condition is true and stops with the message when it is false. A **test** calls a function with inputs whose answer you worked out by hand and asserts that the function agrees:
%[text] `assert(abs(hw7_map(90, 60) - 70) < 1e-9, 'MAP of 90/60 should be 70')`
%[text] - Compare decimals with a tolerance, as above, never with `==`: 0.1 + 0.2 is not exactly 0.3 in a computer.
%[text] - Test small, hand-made inputs where you know the answer, not the 120-patient file.
%[text] - Test the edge cases too: a missing value, a vector instead of a number, a bad input that should be rejected. \
%[text] # Your turn: three function files
%[text] Save all three files in this week's folder, `assignments/HW7`, with exactly these names. Each section below runs your function on a small input as soon as the file exists, and prints `NaN` until then.
%[text] **F1.** Write `hw7_map.m`, a function `map = hw7_map(systolic, diastolic)` that returns the mean arterial pressure (systolic + 2 diastolic) / 3 for every element of its two inputs. It must check its inputs:
%[text] - If the two inputs are not the same size, stop with the identifier `'hw7:sizeMismatch'`.
%[text] - If any systolic value is smaller than its diastolic value, stop with the identifier `'hw7:badPressure'`. \
if exist('hw7_map', 'file')
    map_check = hw7_map([120 150], [80 90])
    try
        hw7_map(80, 120);
        map_rejects_bad = false
    catch err
        map_rejects_bad = strcmp(err.identifier, 'hw7:badPressure')
    end
else
    map_check = NaN
    map_rejects_bad = NaN
end
%%
%[text] **F2.** Write `hw7_summary.m`, a function `s = hw7_summary(x)` that ignores the `NaN` values in `x` and returns a struct with the fields `n` (how many values are left), `mean`, `sd` (standard deviation), `min` and `max`. If `x` is not numeric (`isnumeric`), stop with the identifier `'hw7:notNumeric'`.
if exist('hw7_summary', 'file')
    summary_check = hw7_summary([4 8 NaN 6])
    try
        hw7_summary("high");
        summary_rejects_text = false
    catch err
        summary_rejects_text = strcmp(err.identifier, 'hw7:notNumeric')
    end
else
    summary_check = NaN
    summary_rejects_text = NaN
end
%%
%[text] **F3.** Write `hw7_clean.m`, a function `clean = hw7_clean(T)` that takes a patient table and returns it without the rows that cannot be used:
%[text] - any row where heart rate, systolic, diastolic or glucose is `NaN`;
%[text] - any row whose heart rate is below 30 or above 220 bpm (a sensor that was off, or a typing error). \
%[text] If `T` is not a table (`istable`), stop with the identifier `'hw7:notTable'`. The small table `tiny` below is made by hand so that you know the answer: only P2 and P5 should survive.
tiny = table(["P1"; "P2"; "P3"; "P4"; "P5"], [72; 80; 0; 65; 90], [120; 135; 118; NaN; 142], ...
    [80; 85; 76; 70; 95], [95; 140; 101; 99; 112], 'VariableNames', ...
    {'patient_id', 'heart_rate_bpm', 'systolic_mmHg', 'diastolic_mmHg', 'glucose_mgdL'});
tiny.glucose_mgdL(1) = NaN;
tiny
if exist('hw7_clean', 'file')
    tiny_clean = hw7_clean(tiny)
else
    tiny_clean = NaN
end
%%
%[text] ### The main program
%[text] **F4.** Now connect the pieces. Replace each `NaN` with a call to your functions (and the table from section C, `patients`):
%[text] - `clean`: the cleaned patient table.
%[text] - `n_removed`: how many rows the cleaning removed.
%[text] - `clean_map`: the MAP of every patient in `clean`.
%[text] - `type2_map`: the summary struct of the MAP of the **type2** patients in `clean`. \
clean = NaN;
n_removed = NaN
clean_map = NaN;
type2_map = NaN
%%
%[text] **F5.** Print one line of a report with `fprintf` that uses `type2_map`, for example: "Type 2 diabetes: MAP 98.4 +/- 9.1 mmHg (n = 27)". (Not checked, but the PDF will show it.)
% F5: edit the code between these lines (use as many lines as you need)
% ------------------------------------------- %

% ------------------------------------------- %
%%
%[text] # Your turn: tests
%[text] **F6.** Below this text, write **at least four** `assert` lines that test your three functions with small inputs whose answers you know. Include at least one decimal answer (with a tolerance), one test of `hw7_summary` that has a `NaN` in its input, and one test that uses `tiny`. When every assert runs without stopping, change `tests_passed` to `true`.
%[text] (To test that a bad input is rejected, copy the `try` ... `catch` pattern from F1.)
% F6: edit the code between these lines (use as many lines as you need)
% ------------------------------------------- %

% ------------------------------------------- %
tests_passed = NaN
%%
%[text] **F7.** A classmate's `hw7_map` returns (systolic + diastolic) / 2 instead of the MAP. Its handle is given below as `wrong_map`. Here are two tests someone could write:
%[text] - Test A: `assert(hw7_map(90, 90) == 90)`
%[text] - Test B: `assert(abs(hw7_map(120, 80) - 93.33) < 0.01)` \
%[text] The two lines below check each test's condition on `wrong_map` (true means that test would pass, so it would **not** notice the mistake). Run the section. Which test catches the mistake, and why does the other one pass even though the formula is wrong? (Work out the correct MAP for 90/90 to see.)
wrong_map = @(s, d) (s + d) / 2;              % the classmate's version
testA_passes = abs(wrong_map(90, 90) - 90) < 0.01
testB_passes = abs(wrong_map(120, 80) - 93.33) < 0.01
F7 = "";
%%
%[text] **F8.** Why is it better to put the `'hw7:badPressure'` check inside `hw7_map` than in the main program that calls it?
F8 = "";
%%
%[text] ## G. Your own linear solver
%[text]
%[text] **Thread (linear systems):** in Homework 4.0 you solved the tracer system with `A\b` and `rref`, and an upper-triangular system by hand with back substitution. Now you write the method behind them as a function file, and test it the way section F taught you.
%[text] **Gaussian elimination** solves A\*x = b in two stages. Work on the **augmented** matrix `Ab = [A b]`, so that every row operation changes A and b together.
%[text] 1. **Forward elimination.** For each column k = 1 to n-1, subtract a multiple of row k from every row i below it, so that column k becomes 0 under the diagonal. The multiple is `factor = Ab(i,k) / Ab(k,k)`.
%[text] 2. **Back substitution.** The system is now upper-triangular. Solve the last row first and work upward: `x(i) = (Ab(i,end) - Ab(i,i+1:n)*x(i+1:n)) / Ab(i,i)`. (For i = n the product is of two empty arrays, which MATLAB counts as 0.) \
%[text] **Partial pivoting.** Step 1 divides by `Ab(k,k)`, the **pivot**. If it is 0 the method fails, and if it is tiny the round-off errors grow. So before eliminating column k, find the row (from row k down) with the largest absolute value in column k and swap it into row k: `[~, p] = max(abs(Ab(k:n, k))); p = p + k - 1; Ab([k p], :) = Ab([p k], :);`. Swapping two equations does not change the solution.
%[text] The whole algorithm in pseudocode:
%[text] `check the inputs; n = number of rows; Ab = [A b]`
%[text] `for k = 1 to n-1`
%[text] `    swap the row with the largest |Ab(row, k)| (rows k to n) into row k`
%[text] `    for i = k+1 to n`
%[text] `        row i = row i - Ab(i,k)/Ab(k,k) * row k`
%[text] `for i = n down to 1`
%[text] `    x(i) = (Ab(i, n+1) - sum of Ab(i, j)*x(j) for j > i) / Ab(i, i)`
%[text] # Your turn
%[text] **G1. By hand, on paper.** Exam 2 asks you to do this with pencil and paper, so practice it here (Lecture 8.2 did one on the board). A pharmacy mixes three stock solutions into one IV bag; x1, x2 and x3 are the volumes of solutions 1, 2 and 3 (in units of 100 mL). The three electrolyte targets give the system A\_iv \* x = b\_iv below.
%[text] 1. Write the augmented matrix \[A\_iv b\_iv\].
%[text] 2. **Forward elimination.** For column 1, then column 2, write each factor (entry to remove ÷ pivot), the row operation (for example "row 2 − 2 × row 1") and the whole matrix after each column. Do not swap rows: by hand any nonzero pivot works (`gauss_solve` swaps to keep round-off small).
%[text] 3. **Back substitution.** Solve the last row for x3, then work upward, showing each step.
%[text] 4. Take a clear **photo or scan of your page** and upload it to Canvas with this homework's PDF. The handwritten work is what is graded for G1.
%[text] Then type your final upper-triangular augmented matrix (3-by-4) into `U_hand` and your solution (a column) into `x_hand`. When you are done, check `x_hand` with `A_iv\b_iv`.
A_iv = [1 2 1; 2 5 3; 1 5 6];
b_iv = [7; 18; 25];
U_hand = NaN
x_hand = NaN
%%
%[text] **G2.** Write `gauss_solve.m` in `assignments/HW7`. Its first two lines must be:
%[text] `function x = gauss_solve(A, b)`
%[text] `% GAUSS_SOLVE  Solve A*x = b by Gaussian elimination with partial pivoting and back substitution.`
%[text] - It returns x as a **column**, whatever the shape of b.
%[text] - If A is not square, stop with the identifier `'gauss_solve:notSquare'`.
%[text] - If b does not have one entry per row of A, stop with the identifier `'gauss_solve:sizeMismatch'`.
%[text] - If A is singular, stop with the identifier `'gauss_solve:singular'` (steps 4 and 6 below). Stop with `error(identifier, message)`, as `hw7_map` does. \
%[text] **How `gauss_solve` works.** It is what you did by hand in G1, with one extra step, **partial pivoting**, before each column is eliminated:
%[text] 1. Put the augmented matrix together: `Ab = [A b]`.
%[text] 2. **Forward elimination:** for each pivot column k = 1 to n − 1, do steps 3 to 5.
%[text] 3. **Partial pivoting:** look down column k, from row k to the bottom, find the row with the largest absolute value, and **swap** it with row k. `[~, r] = max(abs(Ab(k:n, k)))` gives its position counted from row k, so its row number is `r + k - 1`, and `Ab([k r], :) = Ab([r k], :)` swaps two rows. Choose the pivot again for every column, with the numbers as they are **now**: each elimination changes the entries below.
%[text] 4. If the pivot `Ab(k, k)` is still 0, the whole column below it is zero and A is singular: stop with `'gauss_solve:singular'`.
%[text] 5. Eliminate every row below the pivot: row i ← row i − (Ab(i, k) / Ab(k, k)) × row k.
%[text] 6. After the loop, check the **last** pivot `Ab(n, n)` too: if it is 0, stop with `'gauss_solve:singular'`.
%[text] 7. **Back substitution**, from the last row up, as in G1 (no swaps here). \
%[text] Why swap? A zero pivot would mean dividing by 0 even when the system has an answer (for `[0 1; 1 0]` the answer is [2; 1]), and a tiny pivot makes a huge factor that blows up round-off errors. With the largest entry as the pivot, every factor is at most 1 in size. By hand in G1 you did not need it: every pivot there was nonzero.
%[text] Do not call `\`, `inv`, `rref` or `linsolve` inside it: the point is to write the method yourself. (In practice you use `A\b`, which does the same with fast compiled code.) You will use `gauss_solve` again in Homeworks 8, 9 and 12. The lines below run it on the shared tracer system as soon as the file exists, then on a system that **needs** a row swap and on a singular one, to check steps 3 and 6.
A = [4 -1 -1; -1 3 -1; -1 -1 5];
b = [30; 10; 40];
if exist('gauss_solve', 'file')
    x_gauss = gauss_solve(A, b)
else
    x_gauss = NaN
end
A_swap = [0 1; 1 0];  b_swap = [1; 2];   % first pivot is 0: needs a swap
if exist('gauss_solve', 'file')
    try
        x_swap = gauss_solve(A_swap, b_swap)        % should be [2; 1]
    catch err
        x_swap = NaN                                % it stopped: swap before testing
    end
    try
        gauss_solve([1 2; 2 4], [1; 2]);            % row 2 is twice row 1: singular
        singular_id = ""
    catch err
        singular_id = string(err.identifier)        % should be "gauss_solve:singular"
    end
else
    x_swap = NaN
    singular_id = ""
end
%%
%[text] **G3.** Test it with `assert`, as in F6. Write two `assert` lines: one that checks `norm(gauss_solve(A, b) - A\b) < 1e-10` on the tracer system, and one that does the same on the random 5-by-5 system `A5`, `b5`. (`norm` of a vector is its length, so the test says the two answers agree to about 10 decimal places.) When both pass, set `gauss_matches_backslash` to `true`.
rng(3053);
A5 = rand(5) + 5*eye(5);
b5 = rand(5, 1);
% G3: edit the code between these lines (use as many lines as you need)
% ------------------------------------------- %

% ------------------------------------------- %
gauss_matches_backslash = NaN
%%
%[text] **G4.** Check that the input checks work. Inside a `try` ... `catch err` block (copy the pattern from F1), call `gauss_solve` with the 2-by-3 matrix `[1 2 3; 4 5 6]` and the column `[1; 2]`. In the `catch` part, store `string(err.identifier)` in `gauss_error_id`.
gauss_error_id = "";
% G4: edit the code between these lines (use as many lines as you need)
% ------------------------------------------- %

% ------------------------------------------- %
gauss_error_id
%%
%[text] ## H. Wrap up
%[text] **H1.** What was the most confusing part of this homework?
H1 = "";
%%
%[text] ## Check and submit
%[text] Press **Run** to run the whole file from top to bottom. The line below checks your answers and lists each one as correct, wrong or blank.
%[text] A few seconds after the run finishes, a PDF of it is saved in this week's homework folder, next to this file. Watch the Command Window for the "Saved" message. Fix what is wrong and press **Run** again as often as you like. Every run saves a new PDF, and each PDF ends with the history of all your runs. Upload the newest PDF to Canvas.
%[text] Upload your function files `hw7_map.m`, `hw7_summary.m`, `hw7_clean.m` and `gauss_solve.m` to Canvas with the PDF (the PDF shows their results but not their code), and the photo or scan of your handwritten G1.
%[text] **Grading:** 80% for completion (a full, honest attempt at every question) and 20% for correctness.
check_HW7_1
fprintf('done!!\n')

%[appendix]{"version":"1.0"}
%---
%[metadata:view]
%   data: {"layout":"inline","rightPanelPercent":40}
%---
