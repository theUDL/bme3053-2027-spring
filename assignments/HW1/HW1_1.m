%[text] # Homework 1.1 - Introduction to MATLAB
%[text] **Goal:** get comfortable running code, using MATLAB as a calculator, storing values in variables and keeping your session tidy, and learn what is inside the computer that runs your code: bits and bytes, how many bits a number needs, adding in binary, and overflow.
%[text] **How to work:** the file is split into sections. Click inside a section and press **Ctrl+Enter** (**Cmd+Enter** on a Mac) to run only that section. Replace every `NaN` with your own code (`NaN` means "not a number"; it is only a placeholder). Type written answers between the quotes `""`.
%[text] This homework is practice. Try every question yourself before asking a classmate or an AI. Getting an error is a normal part of programming, and section D is about exactly that.
clear; close all; clc;
% The next lines find your course folder (the one that holds activate.m) and set MATLAB up. Leave them as they are.
try
    course_folder = fileparts(matlab.desktop.editor.getActiveFilename);
catch
    course_folder = '';
end
for try_folder = {course_folder, fileparts(mfilename('fullpath')), pwd, fileparts(which('activate'))}
    course_folder = try_folder{1};
    while ~isempty(course_folder) && ~isfile(fullfile(course_folder, 'activate.m')) && ~strcmp(course_folder, fileparts(course_folder))
        course_folder = fileparts(course_folder);
    end
    if ~isempty(course_folder) && isfile(fullfile(course_folder, 'activate.m'))
        break
    end
end
if isempty(course_folder) || ~isfile(fullfile(course_folder, 'activate.m'))
    error('Cannot find the course folder. Use the path bar in MATLAB to go to your bme3053-2027-spring folder, then press Run again.')
end
run(fullfile(course_folder, 'activate.m'))
cd(course_folder)
%%
%[text] ## A. Finding your way around
%[text] What this text and code is written in is called the "Editor". There are many kinds and forms of text editors (VScode is one such used frequently with python). This is where you will do all your scripting (code writing).
%[text] Run this section, then look around the MATLAB window.
my_first_variable = 3053;
%%
%[text] **A1.** Which panel now lists `my_first_variable` and its value: the Command Window, the Workspace, the Files panel, or the Editor?
A1 = "";
%%
%[text] **A2.** Click in the Command Window, type `my_first_variable + 1` and press Enter. MATLAB stores the result in a variable that you did not name. What is that variable called?
A2 = "";
%%
%[text] **A3.** There is a hidden cat (meet Kumo, my cat!) in one of the folders in the Files panel. Press the side arrows to open the folders. Navigate to and enter that folder (double click), then run this section:
if isfile("hidden.cat")
    figure(1);
    imshow("hidden.cat")
else
    disp("No cat in this folder. Open the folder that contains hidden.cat, then run this section again.")
end
%%
%[text] What item is he right next to?
A3 = "";
%%
%[text] There is a path bar at the top. Click on the original repo name to go back to the original folder. Then click in the empty space next to the path, copy it, and paste it below.
A4 = ""
%[text] ^ This is the path to the working directory. It is very useful to know especially when you want to keep clean organization of your files and data for your project!
%%
%[text] ### Doing the same thing with commands
%[text] Everything you just did by clicking can also be done by typing commands. That matters because commands can go in a script, and a script can repeat them for you without any clicking.
%[text] - `pwd` prints the folder you are in now (it stands for "present working directory").
%[text] - `cd('docs')` moves into the folder called `docs`. `cd('..')` moves up one level, to the folder that contains the one you are in.
%[text] - `ls` lists what is in the folder you are in. \
%[text] ### Let MATLAB finish your typing: the Tab key
%[text] You rarely need to type a whole name. Type its first few letters and press **Tab**:
%[text] - If only one name matches, MATLAB completes it for you.
%[text] - If several match, it shows a list to choose from. \
%[text] Tab works for the variables in your Workspace, for function names, and for file and folder names typed inside quotes. That makes it the safest way to type a path: if Tab will not complete a folder name, the folder is not where you think it is.
%[text] The Command Window also remembers what you have typed. Press the **up arrow** to bring back earlier commands. Type the first letters of a command before pressing it, and only commands that start with those letters come back.
%[text] **A5.** Click in the Command Window, type `my_f` and press Tab. What does MATLAB complete it to?
A5 = "";
%%
%[text] **A6.** You found Kumo in the `docs` folder. This time, go there with a command instead of clicking. The first line remembers where you start. Write a `cd` command that moves into `docs`; try typing `cd('d` and pressing Tab. The lines after it show the cat. Then write a second `cd` command that takes you back to `start_folder`. Both checks should print 1.
start_folder = pwd;
% A6: write a cd command that moves into the docs folder

in_docs = endsWith(pwd, 'docs')
if isfile("hidden.cat")
    imshow("hidden.cat")
end
% A6: write a cd command that goes back to start_folder

back_at_start = strcmp(pwd, start_folder)
%%
%[text] ### Making a folder and copying a file
%[text] Commands can also make folders and copy files:
%[text] - `mkdir(folder)` makes a new folder.
%[text] - `copyfile(source, destination)` copies a file. It does the same job as `cp` in a Mac or Linux terminal and `copy` on Windows. \
%[text] **A7.** Kumo wants to live in this week's homework folder. The first lines store the paths you need (`fullfile` joins folder names into a path; you will use it yourself in Homework 3.1). Write a `mkdir` command that makes `new_folder`, then a `copyfile` command that copies `original_cat` into `new_folder`. The lines after that show the cat from his new home, so from now on he appears every time you press Run.
%[text] If you run this section a second time, MATLAB warns that the folder already exists. That is fine.
cd(start_folder)                                      % makes sure we are back where we started
hw_folder = fullfile('assignments', 'HW1');           % this week's homework folder
new_folder = fullfile(hw_folder, 'cat_copy');         % the folder you will make
original_cat = fullfile('docs', 'hidden.cat');        % where the cat is now
% A7: write a mkdir command that makes new_folder

% A7: write a copyfile command that copies original_cat into new_folder

cat_has_moved = isfile(fullfile(new_folder, 'hidden.cat'))
if cat_has_moved
    imshow(fullfile(new_folder, 'hidden.cat'))
end
%%
%[text] ## B. MATLAB as a calculator
%[text] MATLAB does arithmetic with `+`, `-`, `*`, `/` and `^` (power).
%[text] **B1.** You had 10 dollars and an alligator ate 2. How much do you have left? Replace `NaN` with the calculation, not just the answer, and run the section.
dollars_left = NaN
%%
%[text] **B2.** Write the same calculation again. This line ends with a semicolon. Run the section and compare what you see for B1 and B2.
dollars_left_2 = NaN;
%%
%[text] What does the semicolon change? What does it not change?
B2 = "";
%%
%[text] **B3.** Order of operations. Before you run anything, work out `2 + 3 * 4^2 / 8` in your head or on paper and store your prediction. Then type the expression itself on the second line and let MATLAB compute it. Do not end that line with a semicolon, so that you can compare.
B3_prediction = NaN;
B3_matlab = NaN
%%
%[text] MATLAB follows the usual order of operations: parentheses first, then powers (`^`), then multiplication and division from left to right, then addition and subtraction from left to right. So `10/5*2` is 4 (2, then times 2) and `8^1/3` is 8/3, not the cube root of 8.
%[text] **Careful with a minus sign in front of a power.** MATLAB works out the power before the minus sign, so `-1^4` means `-(1^4)` and gives -1. To raise a negative number to a power, put it in parentheses: `(-1)^4` gives 1. Type both in the Command Window and compare.
%[text] **B4.** Parentheses control the order. A patient has a blood pressure of 120/80 mmHg (systolic/diastolic). Mean arterial pressure is the diastolic pressure plus one third of the difference between systolic and diastolic. Compute it.
map_mmHg = NaN
%%
%[text] ## C. Variables
%[text] A variable is a name that holds a value. A name must start with a letter, can contain only letters, numbers and underscores, and is case-sensitive (`Temp` and `temp` are two different variables).
%[text] **Patient profile:** a 20-year-old patient comes in with heart palpitations. Their heart rate is 120 beats per minute and their temperature is 102 °F. They are 74 inches tall (6 ft 2 in) and weigh 180 pounds.
%[text] **C1.** Store each measurement exactly as given.
age_years = NaN;
heart_rate_bpm = NaN;
temperature_f = NaN;
height_in = NaN;
weight_lb = NaN;
%%
%[text] **C2.** Convert to metric. Use your variables from C1 in the calculations; do not retype the numbers. Celsius is (Fahrenheit - 32) x 5/9. One inch is 0.0254 m. One pound is 0.4536 kg.
temperature_c = NaN
height_m = NaN
weight_kg = NaN
%%
%[text] **C3.** Body mass index is weight in kg divided by height in m squared. Compute it from your variables. A healthy adult BMI is roughly 18 to 25; if yours is far outside that, check your conversions in C2.
bmi = NaN
%%
%[text] **C4.** Ten minutes later the nurse measures the heart rate again and gets 96. Give `heart_rate_bpm` its new value, then compute how many times the heart would beat in one hour at that rate.
heart_rate_bpm = NaN;
beats_per_hour = NaN
%%
%[text] **C5.** Go back to C1, change the weight to 200 pounds and run this section again. Which values changed even though you did not touch their lines? Why is that useful? (Change the weight back to 180 when you are done.)
C5 = "";
%%
%[text] ## D. Reading error messages
%[text] Every line below is broken on purpose. Work through them one at a time: delete the `%` at the start of a line, run the section, read the red error message, then fix the line so that it runs. Only then move on to the next line.
% heart rate = 72;
% 2nd_reading = 98.6;
% dose_mg = 5 (2 + 1);
% Weight = 70;  weight_doubled = weight * 2;
%%
%[text] **D1.** Pick one of the four error messages. In your own words, what was MATLAB telling you, and how did you fix it?
D1 = "";
%%
%[text] ## E. Commands that manage your session
%[text] A few short commands keep your MATLAB session tidy. You will usually type them in the Command Window.
%[text] - `clc` clears the Command Window. Only the text goes away; every variable is still in the Workspace.
%[text] - `clear` deletes every variable from the Workspace. `clear x` deletes only the variable `x`.
%[text] - `who` lists the names of the variables in the Workspace. `whos` lists them in a table with their size, their class (the kind of data, such as `double`) and how many bytes of memory each one uses.
%[text] - `format long` shows numbers with about 15 digits, and `format short` (the normal setting) goes back to 4 digits after the decimal point. `format compact` removes the blank lines around results in the Command Window, and `format loose` puts them back. These only change what you see. The value stored in the variable stays exactly the same. \
%[text] **Careful:** do not type `clear` on its own inside this file. The checker reads your answers from the Workspace, and `clear` would erase every one of them.
%[text] Run this section. It makes two variables, deletes one of them, and then asks `whos` about both.
saline_ml = 500;
glucose_g = 25;
clear glucose_g
whos saline_ml glucose_g
%%
%[text] **E1.** You type `clc` in the Command Window. What happens? Answer with one letter.
%[text] - (a) Every variable in the Workspace is deleted.
%[text] - (b) The text in the Command Window is erased, and the Workspace does not change.
%[text] - (c) The Editor closes this file.
%[text] - (d) MATLAB restarts. \
E1 = "";
%%
%[text] **E2.** A nurse's scratch values are no longer needed. Write a command that deletes only `scratch_temp_c` and keeps `scratch_hr_bpm`. Both checks should print 1.
scratch_temp_c = 37.2;
scratch_hr_bpm = 80;
% E2: write a command that deletes only scratch_temp_c

temp_deleted = ~exist('scratch_temp_c', 'var')
hr_kept = exist('scratch_hr_bpm', 'var') == 1
%%
%[text] **E3.** In your own words, what is the difference between `clc` and `clear`?
E3 = "";
%%
%[text] **E4.** Type `who` and then `whos` in the Command Window. Which of the two tells you how many bytes each variable uses?
E4 = "";
%%
%[text] **E5.** A patient is given two thirds of the full dose. Run this section. The same variable is shown twice, first with `format long`, then with `format short`.
dose_fraction = 2/3;
format long
dose_fraction
format short
dose_fraction
%%
%[text] Under `format short` MATLAB shows 0.6667. Is that the value it stored? Compute `dose_fraction - 0.6667` (use the variable). If the display had changed the stored value, the answer would be 0.
display_gap = NaN
%%
%[text] **E6.** Which of these changes the value stored in a variable? Answer with one letter.
%[text] - (a) `format long`
%[text] - (b) `format compact`
%[text] - (c) `clc`
%[text] - (d) none of them \
E6 = "";
%%
%[text] ### Several statements on one line
%[text] You can put several statements on one line. A comma between them lets the result print, a semicolon hides it, and the end of the line works as always: no semicolon, the result prints.
%[text] **E7.** Before you run it, predict which of the three variables on the line below will be printed, and write your prediction. Then run the section and count how many values were printed.
E7_prediction = "";
hr_bpm = 72, spo2_pct = 98; resp_per_min = 16
values_printed = NaN
%%
%[text] This puts the display back to the normal settings, in case you tried other formats in this section.
format short
format loose
%%
%[text] ## F. What is inside a computer
%[text] Every value you have stored so far lives somewhere physical. Knowing where explains why some things are fast, why some disappear when the computer turns off, and why `whos` talks about bytes.
%[text] - A **bit** is the smallest piece of information a computer stores: a 0 or a 1. A **byte** is 8 bits.
%[text] - n bits can hold 2^n different patterns. One bit holds 2 (0 or 1), two bits hold 4 (00, 01, 10, 11), three bits hold 8. If the patterns stand for whole numbers starting at 0, n bits cover 0 to 2^n - 1.
%[text] - A `double`, MATLAB's normal kind of number, uses 64 bits, which is 8 bytes. An array of 10 doubles uses 10 x 8 = 80 bytes. \
%[text] The main parts of a computer:
%[text] - The **processor** (CPU) carries out the instructions, one small step at a time, billions of times per second.
%[text] - **Memory** (RAM) holds the programs and data in use right now, including your Workspace. It is fast, but it is **volatile**: everything in it is lost when the power goes off.
%[text] - **Storage** (the disk or SSD) keeps your files, such as this `.m` file, while the computer is off. It is **non-volatile**, and much slower than RAM.
%[text] - **Cache** is a small amount of very fast memory inside the processor. It keeps copies of the data the processor is using most, so the processor does not have to wait for RAM. \
%[text] From fastest to slowest: cache, RAM, storage. From smallest to largest, the order is the same.
%[text] The processor understands only **machine language**: instructions written as patterns of bits, specific to that kind of processor. People write in **high-level languages** such as MATLAB, which read much more like math and English, so something has to translate. As you saw in Lecture 1.2, a compiled language is translated into machine code in a separate step before the program can run. MATLAB runs as an interpreted language: when you press Run, MATLAB translates and carries out your statements as it goes, so you see results right away.
%[text] Run this section. `whos` lists the bytes each variable uses.
one_temp_c = 37.0;
ecg_mV = zeros(1, 1000);      % 1000 ECG samples, all 0 for now
whos one_temp_c ecg_mV
%%
%[text] **F1.** A heart monitor stores each reading in 8 bits. How many different values can one reading take? Write it as a calculation with `^`. If the smallest value is 0, what is the largest?
levels_8bit = NaN
max_reading_8bit = NaN
%%
%[text] **F2.** Many ECG recorders store each sample in 12 bits. How many different levels can one sample take?
levels_12bit = NaN
%%
%[text] **F3.** Read the `whos` output from the example above. How many bytes does `one_temp_c` use? How many does `ecg_mV` use?
bytes_one_double = NaN
bytes_ecg = NaN
%%
%[text] **F4.** Your laptop battery dies while MATLAB is open. When you turn it back on, the file you saved is still there, but the Workspace is empty. Where was the Workspace kept? Answer with one letter.
%[text] - (a) on the disk
%[text] - (b) in RAM
%[text] - (c) in the `.m` file
%[text] - (d) in machine language \
F4 = "";
%%
%[text] **F5.** Which list goes from fastest to slowest? Answer with one letter.
%[text] - (a) storage, RAM, cache
%[text] - (b) RAM, cache, storage
%[text] - (c) cache, RAM, storage
%[text] - (d) RAM, storage, cache \
F5 = "";
%%
%[text] **F6.** The processor only understands machine language, but you write MATLAB. In your own words, what happens to your statements when you press Run, and how is that different for a compiled language?
F6 = "";
%%
%[text] ### Bits needed, adding in binary, and overflow
%[text] **Binary numbers.** A computer writes every whole number in **binary** (base 2), with only the digits 0 and 1. In base 10 each place is worth a power of 10; in binary each place is worth a power of 2: from the right, 1, 2, 4, 8, 16, ... . So 1101 in binary is 1x8 + 1x4 + 0x2 + 1x1 = 13, and 0101 is 4 + 1 = 5.
%[text] **How many bits?** To store every whole number from 0 to M you need M + 1 different values, so you need the smallest N with 2^N >= M + 1. A count from 0 to 1000 has 1001 values: 2^9 = 512 is too few and 2^10 = 1024 is enough, so it needs 10 bits. You can find N by trying powers of 2 with `^`, or let MATLAB do it with `N = ceil(log2(M + 1))`: `log2(x)` answers "2 to what power gives x?", and `ceil` rounds up to the next whole number.
%[text] **Adding in binary** works like adding in base 10, column by column from the right, but you carry as soon as a column reaches 2: 0 + 1 = 1, 1 + 1 = 10 (write 0, carry 1), and 1 + 1 plus a carry of 1 = 11 (write 1, carry 1). For example, 0101 + 0011: the right column gives 1 + 1 = 10, write 0 and carry 1; the next gives 0 + 1 + 1 = 10, write 0 and carry 1; the next gives 1 + 0 + 1 = 10, write 0 and carry 1; the last gives 0 + 0 + 1 = 1. The sum is 1000, which is 8 = 5 + 3.
%[text] **Overflow.** A register with a fixed number of bits cannot hold a result that needs one more bit. In 4 bits, 1111 + 0001 = 10000, which needs 5 bits. Hardware usually keeps only the lowest 4 bits, so the result **wraps around** to 0000, like an odometer rolling over: a 4-bit counter goes ..., 14, 15, 0, 1, ... . An **ADC** (analog-to-digital converter: the chip in a recorder that turns a sensor's voltage into numbers) has the same kind of limit: a 12-bit converter's codes run from 0 to 4095, and any input above the top of its range is stored as 4095. The signal is **clipped**, and the top of the waveform is lost for good.
%[text] **MATLAB's integer types.** So far every number has been a `double` (64 bits). MATLAB also has smaller types that hold only whole numbers: `uint8` uses 8 bits for 0 to 255 (the u means unsigned: no negative numbers), `int16` uses 16 bits for -32768 to 32767, and `uint16` uses 16 bits for 0 to 65535. `uint8(250)` stores 250 as a `uint8`. These types do not wrap around: they **saturate**. A result above the largest value becomes the largest value, and a result below the smallest becomes the smallest. `intmax('uint8')` is 255, so `uint8(250) + uint8(10)` gives 255, not 260 and not 4. `intmin` gives the smallest value. Medical images are often stored as `uint8` or `uint16`, so brightening one can pile pixels up at the maximum.
%[text] The example also uses three functions you have not met yet: `bin2dec('0101')` turns binary written as text into its base-10 value (5), `dec2bin(8, 4)` does the opposite and writes 8 as 4 binary digits (`'1000'`), and `mod(a, b)` is the remainder after dividing a by b.
%[text] ### Example
bits_for_1000 = ceil(log2(1000 + 1))
sum_example = dec2bin(bin2dec('0101') + bin2dec('0011'), 4)
counter_4bit = mod(15 + 1, 2^4)      % hardware wrap-around: keep only the lowest 4 bits
brighter = uint8(250) + uint8(10)    % MATLAB saturates at intmax('uint8')
biggest_int16 = intmax('int16')
%%
%[text] ### Your turn
%[text] **F7.** An infusion pump counts drops from 0 to 5000 during one infusion. What is the smallest number of bits its drop counter needs?
F7_bits_drops = NaN
%%
%[text] **F8.** By hand, add 0111 + 0110 in binary. Type the sum's bits as a row of 0s and 1s in square brackets, most significant bit first (the sum in the reading would be `[1 0 0 0]`), and its base-10 value. Check your work with `bin2dec` and `dec2bin`.
F8_sum_bits = NaN
F8_sum_decimal = NaN
%%
%[text] **F9.** A pedometer chip keeps its step count in a 4-bit counter that wraps around. It holds 1111 when one more step (0001) arrives. How many bits would the true sum need, and what base-10 value does the counter hold afterwards? A pulse sensor uses a 10-bit ADC; a strong signal would need code 1300. Which code is actually stored?
F9_bits_needed = NaN
F9_counter_after = NaN
F9_stored_code = NaN
%%
%[text] **F10.** Predict what `uint8(200) + uint8(100)` gives in MATLAB, then calculate it. Also calculate `uint8(50) - uint8(80)` and the largest value a `uint16` can hold (use `intmax`).
F10_prediction = NaN;
F10_uint8_sum = NaN
F10_uint8_difference = NaN
F10_uint16_max = NaN
%%
%[text] ## G. Wrap up
%[text] **G1.** What was the most confusing part of this homework?
G1 = "";
%[text] **G2.** About how many minutes did it take you?
minutes_spent = NaN;
%%
%[text] ## Check and submit
%[text] Press **Run** to run the whole file from top to bottom. The line below checks your answers and lists each one as correct, wrong or blank.
%[text] A few seconds after the run finishes, a PDF of it is saved in this week's homework folder, next to this file. Watch the Command Window for the "Saved" message. Fix what is wrong and press **Run** again as often as you like. Every run saves a new PDF, and each PDF ends with the history of all your runs. Upload the newest PDF to Canvas.
%[text] **Grading:** 80% for completion (a full, honest attempt at every question) and 20% for correctness.
check_HW1_1

%[appendix]{"version":"1.0"}
%---
%[metadata:view]
%   data: {"layout":"onright","rightPanelPercent":40}
%---
