%[text] # Homework 8.2 - The speed competition: the fastest dose finder
%[text] In Homework 8.1 you practiced the tools: vectorization, preallocation, the profiler, testing and git. Here you use all of them on one slow program, and the fastest correct version wins.
%[text] **Before you start:** finish Homework 8.1, at least sections B, D, F, G and H. In section H you made the folder `hw8_competition` with your copy of the starter, `hw8_entry.m`, in it.
%[text] **What you do, in short:**
%[text] 1. Make `hw8_entry.m` faster, one change at a time, without changing its answer. **All the coding happens in that file, not in this one.**
%[text] 2. Upload `hw8_entry.m` to the Canvas assignment **"Homework 8: Speed Competition"**.
%[text] 3. Come back here, answer the two questions at the end, press Run, and upload the PDF with the rest of Homework 8. \
%[text] **Everyone uploads an entry,** even if you did not find all the slow places.
% Ignore this: it is just code that sets up MATLAB for your homework. Run it every time you start working on your homework.
clear; close all; clc;
course_setup;   % finds your course folder and sets MATLAB up
%%
%[text] ## The problem
%[text] A new drug works only if its peak concentration in the blood is above 5 mg/L, and it is toxic above 7 mg/L. Patients absorb and clear it at different rates, so each needs their own dose. `hw8_entry_starter` simulates every patient in a file at 23 candidate doses, finds each patient's smallest safe dose, and returns the mean dose and the fraction of patients with no safe dose (its comments explain the model). It gets the right answer, but it takes about **10 seconds**.
%[text] Your challenge: make `hw8_entry` as **fast** as possible **without changing the answer**. There are **4 places** in the starter that slow it down. Find them and fix them.
%[text] ## The files
%[text] All of them are in `assignments/HW8`:
%[text] - `hw8_competition/hw8_entry.m`: **your entry, the only file you change.** It is a function, so pressing Run on it fails ("Not enough input arguments").
%[text] - `hw8_run_entry.m`: **open it and press Run to try your entry.** It gives `hw8_entry` the practice file, and tells you the time and whether the answer is still right. To step through your code, set a breakpoint in `hw8_entry.m` and run this file.
%[text] - `hw8_check_entry.m`: **the full report.** Type `hw8_check_entry` in the Command Window. It checks the answer, times your entry with `timeit` and tells you how many times faster than the starter it is.
%[text] - `hw8_entry_starter.m`: the original. Leave it as it is, so that you can always compare. \
%[text] ## Step by step
%[text] Type the commands in the MATLAB **Command Window**. The git commands are the ones from Homework 8.1, section H.
%[text] **Step 1. Go to your repository.** Do this every time you start working. First run the first section of this file (the one with `course_setup`): it moves MATLAB to your course folder and lets it find your entry. Then type:
%[text] `cd assignments/HW8/hw8_competition`
%[text] **Step 2. Make sure everything works before you change anything.**
%[text] `hw8_run_entry`
%[text] You should see, after about 10 seconds, a line that starts with `hw8_entry:` and then "Same answer as the starter: correct." If the line starts with `hw8_entry_starter:`, MATLAB cannot find your `hw8_entry.m`: check section H of Homework 8.1, then do step 1 again.
%[text] **Step 3. Find the slowest place.** Click `hw8_entry` in the Profile Summary and look for the lines with the most time (8.1, section F). The profiler makes the slow version take much longer than 10 seconds, so be patient the first time.
%[text] `profile on`
%[text] `hw8_run_entry`
%[text] `profile off`
%[text] `profile viewer`
%[text] **Step 4. Fix that one place** in `hw8_entry.m`, and save the file.
%[text] **Step 5. Test it.** The answer must still be correct, and the time should be shorter.
%[text] `hw8_run_entry`
%[text] **Step 6. If the answer is correct, commit.** Write a message that says what you changed, for example:
%[text] `!git add hw8_entry.m`
%[text] `!git commit -m "Read the file once"`
%[text] **If the answer is wrong** and you cannot find out why, go back to your last commit with the line below. It throws away everything you changed in `hw8_entry.m` since then.
%[text] `!git restore hw8_entry.m`
%[text] **Step 7. Repeat steps 3 to 6** for the next slow place. Once one is gone, a different one becomes the slowest. The last and hardest one: does the code need a loop over the patients and the doses at all? (8.1, section B, including the 2-D part.)
%[text] **Step 8. When you are finished, get your full report** and keep it on the screen for question 1.
%[text] `hw8_check_entry`
%[text] **Step 9. Upload** `hw8_entry.m` to the Canvas assignment "Homework 8: Speed Competition". Do not upload the folder, and do not rename the file. Pushing to GitHub is not required.
%[text] ## The rules
%[text] - The first line of your entry stays exactly `function [mean_dose, frac_none] = hw8_entry(file)`.
%[text] - Read the patients from the file your function is given. The hidden files have other patients, and not always 500 of them.
%[text] - Keep the settings at the top (`doses`, `C_eff`, `C_tox`, `t_end`, `n_steps`) and the method (Euler steps). The answer must be exactly what the starter would give for that file.
%[text] - Base MATLAB only (no toolboxes).
%[text] - No `persistent` or `global` variables: they could remember the answer between timing runs.
%[text] - No plots, no printing, and no files written.
%[text] - Helper functions go at the end of `hw8_entry.m`, as local functions. \
%[text] ## How it is scored
%[text] The instructor runs every entry on the same computer, on three hidden patient files. Your entry must get the right answer on each, and the fastest total time wins. An entry that gets a file wrong (or stops with an error) ranks below every entry that got them all right.
%%
%[text] # Your turn
%[text] Answer these when your entry is finished.
%[text] **1.** Copy three numbers from your last `hw8_check_entry` report: the time of your entry in seconds (on the `time` line), the starter's time in seconds (on the same line, in parentheses), and the speed-up (on the `speed-up` line).
competition_time_s = NaN;
competition_starter_s = NaN;
competition_speedup = NaN;
%%
%[text] **2.** What were the 4 slow places, and what did you change in each? Which change gave the biggest speed-up?
slow_places = "";
%%
%[text] ## Check and submit
%[text] Press **Run** to run the whole file from top to bottom. The line below checks your answers and lists each one as correct, wrong or blank.
%[text] A few seconds after the run finishes, a PDF of it is saved in this week's homework folder, next to this file. Watch the Command Window for the "Saved" message. Fix what is wrong and press **Run** again as often as you like. Every run saves a new PDF, and each PDF ends with the history of all your runs. Upload the newest PDF to Canvas.
%[text] Upload this PDF to Canvas with the rest of Homework 8. Your entry, `hw8_entry.m`, goes in the separate assignment **"Homework 8: Speed Competition"**.
%[text] **Grading:** 80% for completion (a full, honest attempt at every question) and 20% for correctness.
check_HW8_2
fprintf('done!!\n')

%[appendix]{"version":"1.0"}
%---
%[metadata:view]
%   data: {"layout":"inline","rightPanelPercent":40}
%---
