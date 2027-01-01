%[text] # Homework 11.1 - Images in k-space, MRI reconstruction, least squares and statistics
%[text] Last week you took 1-D signals apart with `fft`. This week the same idea works on images, and it is exactly how an MRI scanner makes a picture: the scanner measures the Fourier transform of the body (called **k-space**) and the computer turns it into an image. In the second part you analyze heart-rate data like the data we collect in class: describe it, fit a line to it, and test whether exercise really changed it.
%[text] **Goal:** use `fft2`/`ifft2` on images, reconstruct an MR image from k-space (full and undersampled), fit lines by least squares with `A\b`, fit an exponential decay by linearizing and by nonlinear regression with `fminsearch` and compare the models with SSE and R², and compute a t-test by hand.
%[text] **Accompaniment:** Lecture 14.1 (2-D FFT, filtering and MRI reconstruction) and Lecture 14.2 (least squares, basic statistics and the pulse (PPG) activity). Everything you need to read is in this file.
%[text] **How to work:** each section has a short explanation and an example to run, followed by questions. Click inside a section and press **Ctrl+Enter** (**Cmd+Enter** on a Mac) to run only that section. Replace every `NaN` with your own code and type written answers between the quotes `""`. Where a question says "predict", write your prediction **before** you run the section or read on. This is a week-long assignment, so do a few sections at a time.
%[text] Remember to save your progress as you go!
%[text] **Class data:** `data/HW11/hw11_class_hr.csv` is replaced with the heart rates measured in class on 4/15; it is sent out that evening. Until then the file holds sample data in the same format, so you can start. Pull the course folder again after 4/15 before you finish sections D to F.
% Ignore this: it is just code that sets up MATLAB for your homework. Run it every time you start working on your homework.
clear; close all; clc;
course_setup;   % finds your course folder and sets MATLAB up
data_dir = fullfile('data', 'HW11');
%%
%[text] # Part A. Images and MRI
%[text] ## A. The 2-D FFT
%[text]
%[text] A grayscale image is just a matrix. Each element is one **pixel**, and its value is the brightness: `img(r, c)` is row `r` (row 1 is the **top**) and column `c`. `imagesc(img)` draws it, `axis image` makes the pixels square, `colormap gray` shows it in gray, and `img > 0.5` is a logical image whose true pixels `nnz` counts.
%[text] `fft2(img)` takes the 1-D FFT down every column and then along every row. The result is the image's **2-D spectrum**: how much of each stripe pattern the image contains. `ifft2` goes back. As in 1-D, `fftshift` moves zero frequency to the middle; for an `N x N` image (even `N`) the middle is element `(N/2+1, N/2+1)`.
%[text] - A point at distance `d` from the middle is a stripe pattern with `d` cycles across the image. Close to the middle: slow, smooth changes. Far from the middle: fine detail and sharp edges.
%[text] - Its **direction** from the middle says which way the stripes vary: up/down in the spectrum means the brightness changes from row to row.
%[text] - The middle element is `sum(img(:))`, the total brightness. \
%[text] ### Example
%[text] Stripes that change from row to row, 8 cycles from top to bottom. The spectrum has two bright points, 8 rows above and below the middle (row 33).
rows = (0:63)';
stripes_demo = cos(2*pi*8*rows/64) * ones(1, 64);
K_demo = fftshift(fft2(stripes_demo));
clf
subplot(1, 2, 1); imagesc(stripes_demo); axis image; colormap gray; title('image')
subplot(1, 2, 2); imagesc(abs(K_demo)); axis image; title('|fftshift(fft2)|')
[demo_rows, demo_cols] = find(abs(K_demo) > 100)
%%
%[text] # Your turn
%[text] **A1.** `stripes` below changes from **column to column**, 4 cycles from left to right. Predict where the two bright points of its shifted spectrum are, then compute `K_stripes` and use `find` as in the example to get `peak_rows` and `peak_cols`.
cols = 0:63;
stripes = ones(64, 1) * cos(2*pi*4*cols/64);
A1_prediction = "";
% A1: edit the code between these lines (use as many lines as you need)
% ------------------------------------------- %
K_stripes = NaN;                % placeholder: replace NaN with your answer
peak_rows = NaN;                % placeholder: replace NaN with your answer
peak_cols = NaN;                % placeholder: replace NaN with your answer
% ------------------------------------------- %
peak_rows
peak_cols
%%
%[text] ## B. MRI reconstruction from k-space
%[text]
%[text] An MRI scanner never takes a "photo". With magnetic field gradients it measures the 2-D Fourier transform of the tissue, one row of k-space at a time. Each row (a **phase-encode line**) costs one repetition time, **TR**. So scan time = number of lines x TR.
%[text] Reconstruction is one line of MATLAB: undo the shift, take the inverse 2-D FFT and keep the magnitude:
%[text] `img = abs(ifft2(ifftshift(kspace)))`
%[text] k-space itself is hard to read. Its values span many orders of magnitude, so display `log(1 + abs(kspace))`.
%[text] `hw11_kspace.mat` holds a simulated 128 x 128 k-space of a head phantom (an image built from ellipses, like `phantom(128)` from the Image Processing Toolbox in Lecture 14.1), with a little noise, exactly as a scanner would hand it over: `kspace = fftshift(fft2(image)) + noise`.
%[text] ### Example
load(fullfile(data_dir, 'hw11_kspace.mat'), 'kspace');
clf
imagesc(log(1 + abs(kspace))); axis image; colormap gray
title('log(1 + |k-space|)')
%%
%[text] # Your turn
%[text] **B1.** Reconstruct the image into `mri_img` and show it with `imagesc`, `axis image` and `colormap gray`.
% B1: edit the code between these lines (use as many lines as you need)
% ------------------------------------------- %
mri_img = NaN;                  % placeholder: replace NaN with your answer
% ------------------------------------------- %
%%
%[text] **B2.** The patient has a small bright lesion; it is the only tissue brighter than 1.1. Make the logical image `lesion = mri_img > 1.1`, count its pixels, and find its center: `[r, c] = find(lesion)` gives the row and column of every lesion pixel, so the center is `round(mean(r))`, `round(mean(c))`.
% B2: edit the code between these lines (use as many lines as you need)
% ------------------------------------------- %
lesion = NaN;                   % placeholder: replace NaN with your answer
lesion_pixels = NaN;            % placeholder: replace NaN with your answer
lesion_row = NaN;               % placeholder: replace NaN with your answer
lesion_col = NaN;               % placeholder: replace NaN with your answer
% ------------------------------------------- %
lesion_pixels
lesion_row
lesion_col
%%
%[text] ## C. Undersampling and filtering in k-space
%[text]
%[text] Patients move, and scanner time is expensive, so we want fewer lines. What we skip decides what goes wrong:
%[text] - **Skip every other line.** Half the time, but the lines are now twice as far apart in k-space, so the field of view halves. Anything outside it **wraps around** to the other side of the image: a **ghost** copy shifted by half the image (the same aliasing you saw with too-slow sampling in time).
%[text] - **Keep only the middle lines.** The overall shape and contrast survive (they live in the middle of k-space) but the fine detail is gone: the image is **blurred**, with ripples next to sharp edges (**ringing**).
%[text] - **Keep only the outer part.** Only the edges survive. \
%[text] Multiplying k-space by a mask and reconstructing is exactly the frequency-domain filtering you did on the ECG in Homework 10.1, in two dimensions: keeping the middle is a **low-pass** filter, removing it is a **high-pass** filter.
%[text] ### Example
%[text] Keep the middle 64 lines (rows 33 to 96) and all columns:
k_demo = zeros(128);
k_demo(33:96, :) = kspace(33:96, :);
head_demo = abs(ifft2(ifftshift(k_demo)));
clf
imagesc(head_demo); axis image; colormap gray
title('Middle 64 lines only')
%%
%[text] # Your turn
%[text] The full reconstruction, for comparison:
head_ref = abs(ifft2(ifftshift(kspace)));
%[text] **C1.** Make `k_skip`: a copy of `kspace` with every **even** row (2, 4, ..., 128) set to zero. Reconstruct it as `head_skip` and show it next to `head_ref` with `subplot`. Each line takes TR = 0.5 s, so the full 128-line scan takes 64 s. How long would this one take? (Look at the picture: where does the ghost copy of the head appear?)
% C1: edit the code between these lines (use as many lines as you need)
% ------------------------------------------- %
k_skip = NaN;                   % placeholder: replace NaN with your answer
head_skip = NaN;                % placeholder: replace NaN with your answer
C1_scan_s = NaN;                % placeholder: replace NaN with your answer
% ------------------------------------------- %
C1_scan_s
%%
%[text] **C2.** Make `k_low`, which keeps only the central 32 x 32 block of `kspace` (rows 49 to 80 **and** columns 49 to 80) and is zero everywhere else. Reconstruct `head_low`. Measure how far it is from the full image with the relative error `norm(head_low - head_ref, 'fro') / norm(head_ref, 'fro')`.
% C2: edit the code between these lines (use as many lines as you need)
% ------------------------------------------- %
k_low = NaN;                    % placeholder: replace NaN with your answer
head_low = NaN;                 % placeholder: replace NaN with your answer
C2_rel_error = NaN;             % placeholder: replace NaN with your answer
% ------------------------------------------- %
C2_rel_error
%%
%[text] **C3.** Look at `head_low`. Could a radiologist still find the lesion? What do you see near the edge of the skull?
C3 = "";
%%
%[text] # Part B. Statistics and least squares
%[text] ## D. Describing the class data
%[text]
%[text] `hw11_class_hr.csv` holds one row per volunteer from the in-class activity (no names): `exercise_hr_per_wk` (hours of exercise in a usual week, self-reported), `rest_bpm` (heart rate from a 10 s finger pulse (PPG) recording at rest) and `post_bpm` (heart rate from a 10 s recording right after 10 jumping jacks).
%[text] - `mean`, `median`, `min`, `max` summarize the center and range. `std` is the **sample standard deviation**, which divides by `n - 1`.
%[text] - The **standard error of the mean**, `std(x)/sqrt(n)`, says how precisely the mean is known; it shrinks as `n` grows.
%[text] - A **histogram** shows the whole distribution. `histogram(x, 'BinWidth', 5)` puts values into 5-unit bins; `hold on` draws a second one on the same axes. Use `'FaceAlpha', 0.5` so both stay visible. \
%[text] ### Example
class_hr = readtable(fullfile(data_dir, 'hw11_class_hr.csv'));
head(class_hr)
hours = class_hr.exercise_hr_per_wk;
rest = class_hr.rest_bpm;
post = class_hr.post_bpm;
n = height(class_hr);
hours_median = median(hours)
%%
%[text] # Your turn
%[text] **Thread (ECG):** heart rates so far came from one recording at a time (Homeworks 5.1, 8.1, 10.1). Here you describe the heart rates of a whole class with statistics.
%[text] **D1.** Mean and standard deviation of the resting and the post-exercise heart rates, and the standard error of the resting mean.
% D1: edit the code between these lines (use as many lines as you need)
% ------------------------------------------- %
rest_mean = NaN;                % placeholder: replace NaN with your answer
rest_std = NaN;                 % placeholder: replace NaN with your answer
post_mean = NaN;                % placeholder: replace NaN with your answer
post_std = NaN;                 % placeholder: replace NaN with your answer
rest_sem = NaN;                 % placeholder: replace NaN with your answer
% ------------------------------------------- %
rest_mean
rest_std
post_mean
post_std
rest_sem
%%
%[text] **D2.** Draw the histograms of `rest` and `post` on the same axes, with a bin width of 5 bpm, `'FaceAlpha', 0.5`, axis labels and a legend.
clf
% D2: edit the code between these lines (use as many lines as you need)
% ------------------------------------------- %


% ------------------------------------------- %
D2_histograms = numel(findobj(gca, 'Type', 'histogram'))
%%
%[text] **D3.** Each student's change, `hr_change = post - rest`. What were the mean change and the smallest change?
% D3: edit the code between these lines (use as many lines as you need)
% ------------------------------------------- %
hr_change = NaN;                % placeholder: replace NaN with your answer
change_mean = NaN;              % placeholder: replace NaN with your answer
change_min = NaN;               % placeholder: replace NaN with your answer
% ------------------------------------------- %
change_mean
change_min
%%
%[text] ## E. Least squares: fitting a line
%[text]
%[text] In HW 3 and 4 you solved square systems with `A\b`: as many equations as unknowns, one exact answer. Fitting a line `y = b0 + b1*x` to `n` data points gives `n` equations (one per point) but only 2 unknowns. Written as a matrix:
%[text] `A = [ones(n,1), x]`, unknowns `coef = [b0; b1]`, and we want `A*coef` to be as close as possible to `y`.
%[text] There is no exact solution, so we pick the `coef` that makes the sum of squared **residuals** `res = y - A*coef` as small as possible: **least squares**.
%[text] - The **normal equations**: `(A'*A) * coef = A'*y`, a small square system you can solve with `\`.
%[text] - MATLAB's `A\y` with a tall `A` does the least-squares fit directly (and more accurately).
%[text] - `polyfit(x, y, 1)` does the same fit, but returns the slope **first**: `[b1 b0]`.
%[text] - **R²** = `1 - sum(res.^2) / sum((y - mean(y)).^2)`: the fraction of the spread in `y` that the line explains (1 = perfect, 0 = no better than the mean). \
%[text] ### Example
%[text] Systolic pressure change (mmHg) against drug dose (mg) in six patients.
dose = [0; 5; 10; 15; 20; 25];
drop = [1; 4; 9; 11; 16; 18];
A_demo = [ones(6, 1), dose];
coef_demo = A_demo \ drop
p_demo = polyfit(dose, drop, 1)
res_demo = drop - A_demo*coef_demo;
R2_demo = 1 - sum(res_demo.^2) / sum((drop - mean(drop)).^2)
clf
plot(dose, drop, 'o', dose, A_demo*coef_demo, '-')
xlabel('Dose (mg)'); ylabel('Drop in SBP (mmHg)'); legend('data', 'least-squares line')
%%
%[text] # Your turn
%[text] Does weekly exercise go with a lower resting heart rate? Fit `rest = b0 + b1*hours`.
%[text] **E1.** Build the matrix `A_fit` and solve for `coef` with `\`.
% E1: edit the code between these lines (use as many lines as you need)
% ------------------------------------------- %
A_fit = NaN;                    % placeholder: replace NaN with your answer
coef = NaN;                     % placeholder: replace NaN with your answer
% ------------------------------------------- %
coef
%%
%[text] **E2.** Compute the residuals `res` and R². What is the sum of the residuals? (It is not exactly zero on a computer. Why should it be close?)
% E2: edit the code between these lines (use as many lines as you need)
% ------------------------------------------- %
res = NaN;                      % placeholder: replace NaN with your answer
E2_R2 = NaN;                    % placeholder: replace NaN with your answer
% ------------------------------------------- %
E2_R2
E2_res_sum_is_tiny = abs(sum(res)) < 1e-8
%%
%[text] **E3.** Plot the data as circles and the fitted line, with axis labels. Then explain the slope in words, with its units. Does the fit prove that exercising more lowers your resting heart rate?
clf
% E3: edit the code between these lines (use as many lines as you need)
% ------------------------------------------- %


% ------------------------------------------- %
E3 = "";
%%
%[text] ### When a straight line is the wrong model
%[text] A line is only one possible model. A drug cleared by the kidneys does not fall by the same number of mg/L every hour; it falls by the same **fraction** every hour: C(t) = C0\*exp(-k\*t). Fit a line to such data and R² may still look fair, but the residuals show a pattern (positive, then negative, then positive again) and the line predicts negative concentrations at late times. Use the same two tools as before to compare models fitted to the same data: the **sum of squared errors** `SSE = sum((y - y_model).^2)` (smaller is better) and **R²** `= 1 - SSE / sum((y - mean(y)).^2)`.
%[text] There are two ways to fit the exponential.
%[text] - **Linearize.** Take the log of both sides: log C = log C0 - k\*t, a straight line in t. Fit a line to `log(C)` with `polyfit`; then `k = -slope` and `C0 = exp(intercept)`. This is linear regression on transformed data (you did it in Homework 4.0). It is quick, but it makes the errors in **log C** small, not the errors in C, so small concentrations count as much as large ones. Noise in the last, lowest levels can pull the answer away.
%[text] - **Nonlinear regression.** Keep the data as they are and search for the C0 and k that make the SSE of the curve itself as small as possible. The unknown k sits inside `exp`, so there is no matrix equation to solve with `\`. Instead, write the SSE as a function of the parameters, `sse = @(p) sum((C - p(1)*exp(-p(2)*t)).^2)` with `p = [C0 k]`, and let `fminsearch(sse, p0)` search for the minimum, starting from a guess `p0`. The search needs a sensible start; the linearized fit gives one. \
%[text] `fminsearch` is base MATLAB. In practice you would use `fitnlm` or `nlinfit` from the Statistics and Machine Learning Toolbox, which do the same search and also report confidence intervals for the parameters.
%[text] ### Example
%[text] Nine levels over 24 h after a 500 mg IV dose of the antibiotic (the true values behind these simulated measurements are C0 = 12.5 mg/L and k = 0.173 per hour).
t_abx = [0.5; 1; 2; 4; 6; 8; 12; 16; 24];                 % h
C_abx = [11.8; 10.2; 9.1; 6.0; 4.7; 3.0; 1.8; 0.9; 0.4];  % mg/L
SST_abx = sum((C_abx - mean(C_abx)).^2);
% 1. straight line through the raw data
p_line_demo = polyfit(t_abx, C_abx, 1);
sse_line_demo = sum((C_abx - polyval(p_line_demo, t_abx)).^2)
R2_line_demo = 1 - sse_line_demo / SST_abx
% 2. linearize: straight line through log(C)
p_log_demo = polyfit(t_abx, log(C_abx), 1);
k_lin_demo = -p_log_demo(1)
C0_lin_demo = exp(p_log_demo(2))
sse_lin_demo = sum((C_abx - C0_lin_demo*exp(-k_lin_demo*t_abx)).^2)
% 3. nonlinear regression: minimize the SSE of the curve itself
sse_abx = @(p) sum((C_abx - p(1)*exp(-p(2)*t_abx)).^2);
opts = optimset('TolX', 1e-8, 'TolFun', 1e-8);            % search until the answer stops changing
p_nl_demo = fminsearch(sse_abx, [C0_lin_demo, k_lin_demo], opts)
sse_nl_demo = sse_abx(p_nl_demo)
R2_nl_demo = 1 - sse_nl_demo / SST_abx
t_fine = linspace(0, 24, 200);
clf
plot(t_abx, C_abx, 'o', t_fine, polyval(p_line_demo, t_fine), '--', ...
    t_fine, C0_lin_demo*exp(-k_lin_demo*t_fine), ':', t_fine, p_nl_demo(1)*exp(-p_nl_demo(2)*t_fine), '-')
xlabel('Time (h)'); ylabel('Concentration (mg/L)')
legend('data', 'straight line', 'linearized fit', 'nonlinear regression')
%[text] The line misses badly (SSE about 31). The linearized fit is much better (SSE about 2.7) but gives k = 0.147 per hour, because the noisy low levels at 16 and 24 h count heavily on a log scale. Nonlinear regression gets the smallest SSE (about 0.52) and k = 0.171 per hour, close to the true 0.173.
%%
%[text] # Your turn
%[text] A second patient has reduced kidney function, so the same antibiotic is cleared more slowly. Nine levels were drawn over 48 h after a 500 mg IV dose (`t_kid` in h, `C_kid` in mg/L).
%[text] **E4.** Linearize: fit a line to `log(C_kid)` against `t_kid` with `polyfit` into `p_log`. Recover `k_lin` (per hour) and `C0_lin` (mg/L). Then compute the SSE of the curve `C0_lin*exp(-k_lin*t_kid)` against the measured `C_kid` (in mg/L, **not** on the log scale), so that it can be compared with the next fit.
t_kid = [1; 2; 4; 8; 12; 18; 24; 36; 48];
C_kid = [11.2; 9.6; 8.5; 5.5; 4.3; 2.5; 1.2; 0.6; 0.3];
% E4: edit the code between these lines (use as many lines as you need)
% ------------------------------------------- %
p_log = NaN;                    % placeholder: replace NaN with your answer
k_lin = NaN;                    % placeholder: replace NaN with your answer
C0_lin = NaN;                   % placeholder: replace NaN with your answer
E4_sse_lin = NaN;               % placeholder: replace NaN with your answer
% ------------------------------------------- %
p_log
k_lin
C0_lin
E4_sse_lin
%%
%[text] **E5.** Nonlinear regression. Write the anonymous function `sse_fun` of `p = [C0 k]` that returns the SSE of the exponential model for this patient's data. Minimize it with `fminsearch`, starting from `[C0_lin, k_lin]` and passing `opts_kid` as the third input, into `p_nl`. Store the two fitted parameters, the SSE at the minimum and R².
opts_kid = optimset('TolX', 1e-8, 'TolFun', 1e-8);
% E5: edit the code between these lines (use as many lines as you need)
% ------------------------------------------- %
sse_fun = NaN;                  % placeholder: replace NaN with your answer
p_nl = NaN;                     % placeholder: replace NaN with your answer
C0_nl = NaN;                    % placeholder: replace NaN with your answer
k_nl = NaN;                     % placeholder: replace NaN with your answer
E5_sse_nl = NaN;               % placeholder: replace NaN with your answer
E5_R2_nl = NaN;                % placeholder: replace NaN with your answer
% ------------------------------------------- %
C0_nl
k_nl
E5_sse_nl
E5_R2_nl
%%
%[text] **E6.** Compare the two fits (E4 and E5). Which one fits this patient's data better, and which numbers tell you so? Why do they give different values of k?
E6 = "";
%%
%[text] ## F. Did exercise change the heart rate? A t-test by hand
%[text]
%[text] A **hypothesis test** asks whether a difference is bigger than chance alone would give. The **null hypothesis** says there is no real difference. The **t statistic** is the difference divided by its standard error, and the **p-value** is the chance of a t at least that big (either sign) if the null hypothesis were true. By convention, p < 0.05 means "reject the null hypothesis".
%[text] **Paired t-test** (the same people measured twice): work with the differences `d`.
%[text] `t = mean(d) / (std(d) / sqrt(n))`, with `df = n - 1` degrees of freedom.
%[text] **Two-sample t-test** (two separate groups of sizes `n1`, `n2`, pooled variance):
%[text] `sp = sqrt(((n1-1)*s1^2 + (n2-1)*s2^2) / (n1 + n2 - 2))`
%[text] `t = (m1 - m2) / (sp * sqrt(1/n1 + 1/n2))`, with `df = n1 + n2 - 2`.
%[text] **The p-value.** Lecture 14.2 used `tcdf`, `ttest` and `ttest2` from the Statistics and Machine Learning Toolbox. This homework uses base MATLAB's `betainc`, which gives the same two-sided p-value as `2*(1 - tcdf(abs(t), df))`:
%[text] `p = betainc(df / (df + t^2), df/2, 0.5)`
%[text] ### Example
%[text] Systolic pressure in 8 patients before and after a drug.
bp_before = [142 150 138 160 155 148 152 145];
bp_after  = [135 146 136 150 149 147 145 140];
d_demo = bp_after - bp_before;
n_demo = numel(d_demo);
t_demo_stat = mean(d_demo) / (std(d_demo) / sqrt(n_demo))
df_demo = n_demo - 1;
p_demo_val = betainc(df_demo / (df_demo + t_demo_stat^2), df_demo/2, 0.5)
%[text] (Optional, not checked: with the toolbox, `[h, p] = ttest(bp_after, bp_before)` gives the same p in one call.)
%%
%[text] # Your turn
%[text] **F1.** Paired t-test on `post` against `rest`: compute `t_paired`, `df_paired` and `p_paired`.
% F1: edit the code between these lines (use as many lines as you need)
% ------------------------------------------- %
t_paired = NaN;                 % placeholder: replace NaN with your answer
df_paired = NaN;                % placeholder: replace NaN with your answer
p_paired = NaN;                 % placeholder: replace NaN with your answer
% ------------------------------------------- %
t_paired
df_paired
p_paired
%%
%[text] **F2.** At the 0.05 level, do we reject the null hypothesis? Store `true` or `false`.
F2_reject = NaN
%%
%[text] **F3.** Do students who exercise at least 4 hours a week have a different **resting** heart rate from the others? Split `rest` into `rest_active` (`hours >= 4`) and `rest_less` (the rest). Then do a pooled two-sample t-test: `t_two`, `df_two`, `p_two`.
% F3: edit the code between these lines (use as many lines as you need)
% ------------------------------------------- %
rest_active = NaN;              % placeholder: replace NaN with your answer
rest_less = NaN;                % placeholder: replace NaN with your answer
t_two = NaN;                    % placeholder: replace NaN with your answer
df_two = NaN;                   % placeholder: replace NaN with your answer
p_two = NaN;                    % placeholder: replace NaN with your answer
% ------------------------------------------- %
t_two
df_two
p_two
%%
%[text] **F4.** Why is the paired test the right one for F1, but a two-sample test the right one for F3?
F4 = "";
%%
%[text] ## G. Wrap up
%[text] **G1.** What was the most confusing part of this homework?
G1 = "";
%%
%[text] ## Check and submit
%[text] Press **Run** to run the whole file from top to bottom. The line below checks your answers and lists each one as correct, wrong or blank.
%[text] A few seconds after the run finishes, a PDF of it is saved in this week's homework folder, next to this file. Watch the Command Window for the "Saved" message. Fix what is wrong and press **Run** again as often as you like. Every run saves a new PDF, and each PDF ends with the history of all your runs. Upload the newest PDF to Canvas.
%[text] **Grading:** 80% for completion (a full, honest attempt at every question) and 20% for correctness.
check_HW11_1
fprintf('done!!\n')

%[appendix]{"version":"1.0"}
%---
%[metadata:view]
%   data: {"layout":"inline","rightPanelPercent":40}
%---
