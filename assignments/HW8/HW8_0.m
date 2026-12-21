%[text] # Homework 8.0 - Chapter 4 exercises: program development and testing
%[text] These are the end-of-chapter exercises from Chapter 4 of the course textbook (*MATLAB Programming for Biomedical Engineers and Scientists*, "Program Development and Testing"; the PDF is `readings/Textbook_Ch04_Program_Development_and_Testing.pdf`). The exercises and their numbers are the book's (some shortened); the notes added for this course are marked with the lecture they come from. They practice the debugging and incremental development from Lectures 9.1 and 9.2. This part is not checked automatically.
%[text] **Where to work:** write everything in `HW8_0_exercises.m` in this folder (see Submit below). The data files are already in `assignments/HW8`: `blood_pressure.mat`, `bellows_sub.mat` and `sugar1.txt` ... `sugar5.txt`. The starter's first line, `course_setup;`, makes sure MATLAB can find them.
%[text] **Submit:** one MATLAB script, `HW8_0_exercises.m` (a starter is in this folder), with every exercise in its own section. Each section starts with `%%` and the exercise number, for example `%% Exercise 4.3`. Put any function you write at the end of the script, as a local function. The starter ends with a `%% Submit` section: press **Run** and it saves a PDF of the whole script with its output and figures (`HW8_0_exercises.pdf`, next to the script). Upload that PDF to Canvas. (If the script stops on an error, type `submit_pdf('HW8_0_exercises.m')` in the Command Window; the PDF is still made and shows the error.) **Grading:** 80% for completion (a full, honest attempt at every assigned exercise) and 20% for correctness.
%%
%[text] ## Exercise 4.1
%[text] The code below is meant to loop over an array and display each number it contains, one at a time. It is badly written and needs to be corrected.
%[text] `% Display elements of an array one by one.`
%[text] `% Array of values`
%[text] `myArray = [12, -1, 17, 0.5]`
%[text] `for myArray`
%[text] `disp(myArray)`
%[text] `end`
%[text] 1. Type the code into the Editor and use the Editor's hints (the red and orange marks on the right) to find the syntax errors. While there are syntax errors, the Editor will not let you set breakpoints. Once the syntax errors are fixed, set a breakpoint on the first line and run. Step through the code with **Step** to find and fix the remaining errors.
%[text] 2. Find and fix any style problems: things that do not stop the code running but make it look or behave worse.
%%
%[text] ## Exercise 4.2
%[text] Type the following code into the Editor (it contains errors).
%[text] `clear, close all`
%[text] `% Get 30 random integers between -10 and 10`
%[text] `vals = randi(21, 1, 30) - 11;`
%[text] `for k = 1:1:numel(vals)`
%[text] `   if (vals(n) > 0)`
%[text] `       sumOfPositives = sumOfPositives + vals(n)`
%[text] `   end`
%[text] `end`
%[text] `disp('The sum of the positive values is:')`
%[text] `disp(sumOfPositives)`
%[text] 1. Explain what the different parts of this code are trying to do. What is the main aim of the code?
%[text] 2. Find the errors and style problems and fix them using the debugger.
%[text] 3. (Lecture 9.1) Replace the whole loop with one line that uses logical indexing.
%%
%[text] ## Exercise 4.3
%[text] The function below has errors. It is meant to evaluate a quadratic polynomial at one x value or at an array of x values. Type it at the end of your script, as a local function.
%[text] `function [ ys ] = evaluate_quadratic(coeffs, xs)`
%[text] `% Usage: evaluate_quadratic(coeffs, xs)`
%[text] `%`
%[text] `% Find the result of calculating a quadratic`
%[text] `% polynomial with coefficients given at the x`
%[text] `% value(s) given. Return the result in the`
%[text] `% variable ys which must contain the same`
%[text] `% number of elements as xs.`
%[text] `clear`
%[text] `close all`
%[text] `ys = zeros(1, xs);`
%[text] `ys = a  xs^2 + b  xs + c;`
%[text] `end`
%[text] Now type the following into the section for Exercise 4.3. It is the test code for the function.
%[text] `% Test script for evaluate_quadratic.m`
%[text] `clear, close all`
%[text] `x = 3;`
%[text] `coeffs = [1 2 1];`
%[text] `y = evaluate_quadratic(coeffs, x);`
%[text] `fprintf('f(%0.1f) = %0.1f\n', x, y)`
%[text] `xs = -1:0.5:3;`
%[text] `ys = evaluate_quadratic(coeffs, xs);`
%[text] `disp(xs), disp(ys)`
%[text] 1. Run the script with the debugger, with breakpoints in the function. List the errors in the function and say how to fix them.
%[text] 2. Add code to the corrected function that validates the inputs `coeffs` and `xs`, so that it stops with a clear `error` message when they cannot be processed.
%[text] 3. (Lecture 9.2) Add three `assert` lines to that test code that check answers you worked out by hand.
%%
%[text] ## Longer exercises
%[text] The next exercises are open-ended. Develop each one **incrementally**, as in the lectures: write a little, test it, add a little more. Break each task into several functions (at the end of your script) called from that exercise's section. Use the debugger as you go, and use `error` and `warning` to guard against misuse of your functions.
%%
%[text] ## Exercise 4.4
%[text] An oscillatory monitoring device measures systolic and diastolic blood pressure and heart rate. A cuff on the arm is inflated until it blocks blood flow in the artery, then the pressure is slowly reduced. Blood starts to flow again at the patient's systolic pressure. After that, the cuff pressure makes the vessel walls vibrate, and the vibrations stop when the pressure falls below the diastolic pressure. The vibrations are oscillatory (hence the name), and their frequency gives the heart rate.
%[text] `blood_pressure.mat` contains:
%[text] - `p`: pressure measurements in mmHg (without the oscillations), which decrease during the measurement.
%[text] - `peaks`: ones and zeros; a one marks a peak in the oscillations. \
%[text] Both are sampled every 0.05 s (20 samples per second).
%[text] Write a function that takes these two arrays as inputs and returns three outputs: the systolic pressure, the diastolic pressure and the heart rate. In the exercise's section, load the data, call the function and display the results.
%[text] - The systolic pressure is the value of `p` where the **first** non-zero value of `peaks` occurs.
%[text] - The diastolic pressure is the value of `p` where the **last** non-zero value of `peaks` occurs.
%[text] - The heart rate is in beats per minute. One way: find the average time between the non-zero values of `peaks` (the length of one heart cycle) and convert it.
%%
%[text] ## Exercise 4.5
%[text] `bellows_sub.mat` contains part of a respiratory bellows signal, recorded while the subject took deep breaths. The goal is to find the average length of a breathing cycle automatically. Your program should:
%[text] - Load the bellows signal.
%[text] - Work out the time of every measurement in seconds. The signal was sampled at 500 Hz, starting at 0 s.
%[text] - Smooth the signal to remove peaks caused by noise. The book uses `smooth`, which is in the Curve Fitting Toolbox, and that toolbox is not in the course license. Use base MATLAB's `movmean(signal, span)` instead (the same moving average), and try different spans.
%[text] - Plot the smoothed signal against time, so you can judge whether you smoothed enough.
%[text] - Find the times of all the peaks in the smoothed signal. (Reuse your peak-finding code from the Chapter 3 exercises if you have it. `findpeaks` from the Signal Processing Toolbox, which is in your license, does this in one call; try it as a check.)
%[text] - Find the length of every breathing cycle (the time between successive peaks) and the average length. \
%[text] The program should show the plot and print the peak times and the average cycle length.
%%
%[text] ## Exercise 4.6
%[text] A research project is building a portable blood sugar monitor. Normal blood sugar for adults is 4.0-5.9 mmol/L, rising to 7.8 mmol/L after meals. A level above 7.8 mmol/L may indicate diabetes.
%[text] `sugar1.txt` ... `sugar5.txt` hold measurements from a prototype, taken every 10 minutes for 24 hours (144 values per file). Write a program that reads one file and:
%[text] - reports the times and values of any measurement above 7.8 mmol/L or below 4.0 mmol/L;
%[text] - reports the times and average values of any 2-hour period in which the average was above 5.9 mmol/L. \
%%
%[text] ## Exercise 4.7
%[text] Monte Carlo methods use repeated random sampling to get numerical results. Here you estimate pi. Pick random points in the unit square (0 <= x <= 1, 0 <= y <= 1). The fraction that falls inside the unit circle (x^2 + y^2 <= 1) estimates the area of the quarter circle, so 4 times that fraction estimates the area of the whole circle, which is pi. For example, if 17 of 20 points fall inside, the estimate is 4 x 17 / 20 = 3.4.
%[text] Write MATLAB code that does this, split into several functions, with the exercise's section controlling the flow. The user chooses how many points to use, and the program prints a suitable message. Try different numbers of points and see how the estimate changes.
%[text] (Lecture 9.1) Then count the points inside the circle without a loop, and use `timeit` to compare the two versions for a million points.
%%
%[text] ## Exercise 4.8
%[text] The trapezium (trapezoid) rule estimates the integral of f(x) from a to b:
%[text] integral ~ (dx/2) * ( f(x1) + 2 f(x2) + 2 f(x3) + ... + 2 f(x(n-1)) + f(xn) )
%[text] where x1 = a, xn = b, the points are evenly spaced, and dx is the distance between neighboring points.
%[text] Write code that uses the trapezium rule to estimate the integral of f(x) = sin(x) between two limits with a given number of points. The user chooses the limits and the number of points, for example ten points between 0 and pi/4. Check your answer against the exact value, 1 - cos(pi/4), and against MATLAB's `trapz`.

%[appendix]{"version":"1.0"}
%---
%[metadata:view]
%   data: {"layout":"inline","rightPanelPercent":40}
%---
