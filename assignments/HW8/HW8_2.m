%[text] # Homework 8.2 - The speed competition: the fastest dose finder
%[text] In Homework 8.1 you practiced the tools: vectorization, preallocation, the profiler, testing and git. Here you use all of them on one slow program, and the fastest correct version wins.
%[text] **Before you start:** finish Homework 8.1, at least sections B, D, F, G and H. In section H you made the folder `hw8_competition` with your copy of the starter, `hw8_entry.m`, in it.
%[text] **How to work:** the work happens in `hw8_entry.m`, not in this file. Read this page, speed up your entry, then come back and answer the two questions at the end.
% Ignore this: it is just code that sets up MATLAB for your homework. Run it every time you start working on your homework.
clear; close all; clc;
course_setup;   % finds your course folder and sets MATLAB up
%%
%[text] ## The problem
%[text] A new drug works only if its peak concentration in the blood is above 5 mg/L, and it is toxic above 7 mg/L. Patients absorb and clear it at different rates, so each needs their own dose. `hw8_entry_starter` simulates every patient in a file at 23 candidate doses, finds each patient's smallest safe dose, and returns the mean dose and the fraction of patients with no safe dose (its comments explain the model). It gets the right answer, but it takes about **10 seconds**.
%[text] Your challenge: make `hw8_entry` as **fast** as possible **without changing the answer**. There are **4 places** in the starter that slow it down. Find them and fix them.
%[text] ## The rules
%[text] - Your entry is `hw8_competition/hw8_entry.m`, made in section H of Homework 8.1. Its first line must stay `function [mean_dose, frac_none] = hw8_entry(file)`. Read the patients from the file it is given: the hidden files have other patients, and not always 500 of them. Keep the settings at the top (doses, `C_eff`, `C_tox`, `t_end`, `n_steps`) and the method (Euler steps): the answer must be exactly what the starter would give for that file. Base MATLAB only. No `persistent` or `global` variables (they could remember the answer between timing runs), no files written, no plots, no printing. Helper functions go at the end of `hw8_entry.m`, as local functions.
%[text] - `hw8_entry.m` is a function, so pressing Run on it fails ("Not enough input arguments"). Open **`hw8_run_entry.m`** (in `assignments/HW8`) and press Run instead: it calls your `hw8_entry` with the practice file and tells you whether the answer is still right. Set breakpoints in `hw8_entry.m` and run `hw8_run_entry` to step through your code.
%[text] - Run `hw8_check_entry` in the Command Window (after running `activate` once, so MATLAB can find your new folder). It checks the answer, times your entry with `timeit`, and tells you how many times faster than the starter it is. \
%[text] ## How to enter, and how it is scored
%[text] **How to enter:** upload the single file `hw8_entry.m` (from `hw8_competition`) to the separate Canvas assignment **"Homework 8: Speed Competition"**, not with this homework's PDF. Keep its first line exactly `function [mean_dose, frac_none] = hw8_entry(file)`. The instructor runs every entry on the same computer with the same code. Pushing to GitHub is not required.
%[text] **Scoring:** your entry runs on three hidden patient files. It must get the right answer on each; the fastest total time wins. An entry that gets a file wrong (or stops with an error) ranks below every entry that got them all right. Winners are announced on Tuesday 3/30, and they win **chocolate**.
%[text] ## A good plan
%[text] This uses everything in Homework 8.1:
%[text] 1. Profile the starter (8.1, section F). Fix one slow place at a time, starting with the slowest.
%[text] 2. After **every** change, run `hw8_run_entry` or `hw8_check_entry`: the answer must not change (8.1, section G: that is your test). Then commit (8.1, section H): `git add hw8_entry.m` and `git commit -m "Read the file once"`, with a message that says what you changed, so you can go back if a change breaks something.
%[text] 3. Profile again after each fix: once one slow place is gone, a different one becomes the slowest.
%[text] 4. The last and hardest step: does the code need a loop over the patients and the doses at all? (8.1, section B, including the 2-D part.) \
%%
%[text] # Your turn
%[text] Answer these when your entry is finished.
%[text] **1.** Copy your time and the starter's time from your last `hw8_check_entry` report, and the speed-up it printed.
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
