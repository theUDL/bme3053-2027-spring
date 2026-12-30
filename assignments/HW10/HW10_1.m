%[text] # Homework 10.1 - Derivatives, Newton's method and the frequency domain
%[text] This week has two halves. In the first you estimate derivatives from formulas and from measured data, see how the step size controls the error, and let a numerical derivative drive Newton's method. In the second you look at signals as a sum of frequencies: you take the FFT of an audio clip and of a noisy ECG, find the frequencies that matter, and filter out the ones that do not.
%[text] **Goal:** differentiate by hand and with forward, backward and central differences; choose a step size; differentiate data; solve a BME equation with Newton's method and a numerical derivative; compute and read an amplitude spectrum (and the real part, imaginary part and phase of an FFT value, with `'` versus `.'`); filter a signal by masking its FFT and with a moving average.
%[text] **Accompaniment:** Lecture 13.1 (Differentiation and Newton-Raphson) and Lecture 13.2 (FFT, filtering and spectral analysis). Everything you need to read is in this file.
%[text] **How to work:** each section has a short explanation and an example to run, followed by questions. Click inside a section and press **Ctrl+Enter** (**Cmd+Enter** on a Mac) to run only that section. Replace every `NaN` with your own code and type written answers between the quotes `""`. Where a question says "predict", write your prediction **before** you run the section or read on. This is a week-long assignment, so do a few sections at a time.
%[text] Remember to save your progress as you go!
% Ignore this: it is just code that sets up MATLAB for your homework. Run it every time you start working on your homework.
clear; close all; clc;
course_setup;   % finds your course folder and sets MATLAB up
%%
%[text] # Part A. Derivatives and Newton's method
%[text] ## A. Derivatives by hand
%[text] The derivative f'(x) is the slope of f at x: how fast f changes when x changes a little. In BME it is everywhere. Velocity is the derivative of position, the clearance rate of a drug is the derivative of its concentration, and the airflow out of the lungs is the derivative of their volume.
%[text] When you have a formula, you can differentiate it by hand with a few rules (a, k and n are constants):
%[text] - power: the derivative of x^n is n x^(n-1), and of a constant it is 0
%[text] - exponential: the derivative of e^(kx) is k e^(kx)
%[text] - logarithm: the derivative of ln(x) is 1/x
%[text] - sine and cosine: the derivative of sin(kx) is k cos(kx), and of cos(kx) is -k sin(kx)
%[text] - chain rule: the derivative of f(g(x)) is f'(g(x)) times g'(x) \
%[text] In MATLAB, write the function and the derivative you worked out as two anonymous functions. Then you can evaluate either one anywhere, or plot both to check that the slope looks right.
%[text] (MATLAB's Symbolic Math Toolbox can check your work: `syms x; diff(3*x^2 + 2*x)` gives `6*x + 2` (Lecture 13.1). In this homework you differentiate by hand. Note that `diff` on a numeric array does something else entirely: it takes differences between neighboring elements of an array, which you will use in section D.)
%[text] ### Example
f = @(x) 3*x.^2 + 2*x;
df = @(x) 6*x + 2;            % worked out by hand with the power rule
slope_at_1 = df(1)
%%
%[text] # Your turn
%[text] **Thread (drug dosing):** the IV model from Homeworks 2.1 and 3.1 (same model, different patient). You have computed C(t); now you compute how fast it changes, by hand here and by finite differences in sections B and C.
%[text] **A1.** After an IV bolus, a drug's plasma concentration is C(t) = 20 e^(-0.3 t) mg/L, with t in hours. Work out dC/dt by hand and write it as an anonymous function in place of the `NaN*t`. The next line evaluates it at t = 2 hours. (The units are mg/L per hour. The negative sign means the drug is being cleared.)
C = @(t) 20*exp(-0.3*t);
dCdt = @(t) NaN*t;            % A1: replace NaN*t with your derivative
dCdt_at_2 = dCdt(2)
%%
%[text] **A2.** A tumor spheroid grows in culture. Its radius is r(t) = 0.2 + 0.05 t mm, with t in days, and its volume is V = (4/3) pi r^3. Use the chain rule to find dV/dt as a function of t, then evaluate it at t = 4 days.
dVdt = @(t) NaN*t;            % A2: your derivative of V with respect to t
dVdt_at_4 = dVdt(4)
%%
%[text] **A3.** In A2, which rule did you need besides the power rule, and what was the "inside" function?
A3 = "";
%%
%[text] ## B. Forward, backward and central differences
%[text] A computer cannot take a limit, but it can take a small step h. The derivative is the limit of a slope between two points, so a slope between two **close** points is an approximation of it:
%[text] - **forward difference:** f'(x) is about ( f(x+h) - f(x) ) / h
%[text] - **backward difference:** f'(x) is about ( f(x) - f(x-h) ) / h
%[text] - **central difference:** f'(x) is about ( f(x+h) - f(x-h) ) / (2h) \
%[text] Taylor series show how good each one is. The forward and backward errors shrink in proportion to h, which is called **first order**, O(h). The central error shrinks in proportion to h^2, **second order**, O(h^2), because the h terms of the two sides cancel. Halve h and the forward error roughly halves, but the central error drops to a quarter.
%[text] To judge an approximation against the exact value, use the **absolute relative true error** in percent: |exact - approximate| / |exact| x 100.
%[text] ### Example
x0 = 1;
h = 0.1;
forward = (sin(x0+h) - sin(x0)) / h
backward = (sin(x0) - sin(x0-h)) / h
central = (sin(x0+h) - sin(x0-h)) / (2*h)
exact = cos(x0);
error_pct = abs(exact - [forward backward central]) / abs(exact) * 100
%%
%[text] # Your turn
%[text] **B1.** Predict which of the three differences will be closest to the exact dC/dt at t = 2 hours in B2.
B1_prediction = "";
%%
%[text] **B2.** Use the drug concentration `C` from A1 (it is defined again below) with a step of h = 0.5 hours. Estimate dC/dt at t = 2 with each difference. Do not use your answer to A1 here; the exact value is given.
C = @(t) 20*exp(-0.3*t);
t0 = 2;
h = 0.5;
dC_exact = -6*exp(-0.3*t0);
dC_forward = NaN
dC_backward = NaN
dC_central = NaN
%%
%[text] **B3.** Put the three estimates in one row vector, `[forward backward central]`, and calculate the absolute relative true error of each, in percent, in one vectorized line.
B3_error_pct = NaN
%%
%[text] **B4.** Which difference was most accurate? (One word.)
B4_best = "";
%%
%[text] ## C. How small should the step be?
%[text] Section B says "make h smaller and the error drops". That is true only up to a point. A double stores about 16 significant digits. When h is tiny, f(x+h) and f(x) agree in almost all of those digits, and subtracting them throws the agreeing digits away. This is **subtractive cancellation**, a round-off error, and dividing by the tiny h then magnifies what is left. So the total error first falls with h (truncation error shrinks) and then rises again (round-off error grows).
%[text] On a log-log plot the falling part is a straight line whose slope is the order: 1 for forward, 2 for central.
%[text] ### Example
h_list = 10.^-(1:12);
err_sin = abs((sin(1 + h_list) - sin(1)) ./ h_list - cos(1));
loglog(h_list, err_sin, 'o-')
xlabel('step h')
ylabel('absolute error')
title('Forward difference of sin(x) at x = 1')
%%
%[text] # Your turn
%[text] **C1.** For the drug concentration `C` at t = 2, compute the **absolute** error (not in percent) of the forward and the central difference for every step in `h_list`, as two vectors of 12 values. Use element-by-element operators so that you need no loop. Then plot both on one log-log graph with a legend.
C = @(t) 20*exp(-0.3*t);
t0 = 2;
dC_exact = -6*exp(-0.3*t0);
h_list = 10.^-(1:12);
err_fwd = NaN
err_cen = NaN
% C1: edit the code between these lines (use as many lines as you need)
% ------------------------------------------- %

% ------------------------------------------- %
%%
%[text] **C2.** When h shrinks from 0.1 to 0.01 (a factor of 10), by what factor does each error shrink? Divide the first error by the second.
ratio_fwd = NaN
ratio_cen = NaN
%%
%[text] **C3.** Which step gives the smallest central error? Use the second output of `min` to find its position in `h_list`.
best_h_central = NaN
%%
%[text] **C4.** Why does the error grow again for the smallest steps?
C4 = "";
%%
%[text] ### Stopping when the answer stops changing
%[text] In real work you do not know the exact derivative. Instead, start with a step, keep halving it, and stop when two estimates in a row agree: when the **absolute relative approximate error** |new - old| / |new| x 100 is below a tolerance. You did the same thing with bisection and Newton's method.
%[text] **C5.** Start with h = 1 and the central difference for dC/dt at t = 2. Halve h in a `while` loop until the approximate error falls below 0.01 %. Store the final estimate and how many times you halved h.
h = 1;
old_estimate = (C(t0+h) - C(t0-h)) / (2*h);
halvings = 0;
approx_err = 100;
% C5: edit the code between these lines (use as many lines as you need)
% ------------------------------------------- %

% ------------------------------------------- %
C5_estimate = NaN
C5_halvings = NaN
%%
%[text] ## D. Derivatives of measured data
%[text] Often there is no formula, only samples, such as a marker position from motion capture every 20 ms. The same formulas work with neighboring samples in place of x+h and x-h:
%[text] - `diff(x)` gives the differences between neighbors, `x(2)-x(1), x(3)-x(2), ...`, one element shorter than `x`. So `diff(x) ./ diff(t)` is the forward difference at `t(1:end-1)` (or the backward difference at `t(2:end)`). Dividing by `diff(t)` also works when the samples are not evenly spaced.
%[text] - The central difference at the inner points is `(x(3:end) - x(1:end-2)) ./ (t(3:end) - t(1:end-2))`, which belongs to `t(2:end-1)`.
%[text] - `gradient(x, dt)` does it all at once: central differences inside, forward and backward differences at the two ends, so the result has the same length as `x`. \
%[text] Measured data carry noise, and differentiating amplifies it: a small wiggle divided by a small dt is a big wiggle. The second derivative is worse again.
%[text] ### Example
t_ex = [0 1 2 3 4];
y_ex = [0 1 4 9 16];
slopes_forward = diff(y_ex) ./ diff(t_ex)
slopes_gradient = gradient(y_ex, 1)
%%
%[text] # Your turn
%[text] A stroke patient reaches for a cup during a rehab session. Motion capture records the wrist position (in m, to the nearest mm) every 0.02 s for 1 s.
t_reach = 0:0.02:1;
x_reach = round(0.3 * (10*t_reach.^3 - 15*t_reach.^4 + 6*t_reach.^5), 3);
plot(t_reach, x_reach, '.-')
xlabel('time (s)')
ylabel('wrist position (m)')
%%
%[text] **D1.** Compute the forward-difference velocity with `diff`, and the number of elements it has.
v_forward = NaN
D1_length = NaN
%%
%[text] **D2.** Compute the central-difference velocity at the inner points, and the matching time vector.
v_central = NaN
t_central = NaN
%%
%[text] **D3.** Find the peak velocity from `v_central` and the time at which it happens. (The smooth model this data came from peaks at 0.5625 m/s at 0.5 s. Rounding the positions to the nearest mm shifts the peak of the data a little.)
v_peak = NaN
t_peak = NaN
%%
%[text] **D4.** Compute `v_grad` with `gradient` and the sampling step 0.02. Then check that its inner points equal `v_central`: `D4_same` should be `true` (compare with a tolerance of 1e-12, not with `==`).
v_grad = NaN
D4_same = NaN
%%
%[text] **D5.** Differentiate again: apply `gradient` to `v_grad` to get the acceleration `a_grad`. Plot it against `t_reach`. The model's acceleration is a smooth curve with a peak of 1.73 m/s^2. What is the largest value in your `a_grad`?
a_grad = NaN
a_peak = NaN
%%
%[text] **D6.** Why does the acceleration look so much rougher than the velocity, when the position looked perfectly smooth?
D6 = "";
%%
%[text] **D7.** A patient takes an oral dose. Plasma samples were drawn at uneven times. Compute the rate of change between each pair of samples (mg/L per hour) and the midpoint time of each interval. Then find the first midpoint at which the rate is negative: the concentration has peaked before it.
t_draw = [0 0.5 1 1.5 2 3 4 6 8];
c_draw = [0 5.34 7.76 8.63 8.69 7.82 6.62 4.51 3.03];
rate_draw = NaN
t_mid = NaN
D7_first_falling = NaN
%%
%[text] ## E. Newton's method with a numerical derivative
%[text] Newton-Raphson finds a root of f(x) = 0 by following the tangent line down to the x axis:
%[text] x_new = x_old - f(x_old) / f'(x_old)
%[text] In week 6 you wrote f' by hand. That is not always practical: the formula may be long, or f may come out of another program. So replace f' with a central difference. With a small step (h = 1e-6 times the size of x is a good rule) the estimate is so close to the true slope that Newton's method converges just as fast.
%[text] Stop when the absolute relative approximate error |x_new - x_old| / |x_new| is below a tolerance, and always put a cap on the number of iterations in case the method diverges.
%[text] ### Example
%[text] The square root of 3 is the root of x^2 - 3 = 0.
f = @(x) x.^2 - 3;
h = 1e-6;
df_num = @(x) (f(x + h) - f(x - h)) / (2*h);
x_new = 5;
rel_err = 1;
iter = 0;
while rel_err > 1e-10 && iter < 50
    x_old = x_new;
    x_new = x_old - f(x_old) / df_num(x_old);
    rel_err = abs((x_new - x_old) / x_new);
    iter = iter + 1;
end
root_example = x_new
iterations_example = iter
%%
%[text] # Your turn
%[text] **Thread (drug dosing):** in Homeworks 5.1 and 6.1 you found when a tablet stops working with Newton's method and a derivative worked out by hand. Here the derivative is a finite difference.
%[text] After a 500 mg oral dose, a drug's plasma concentration in mg/L is C(t) = 15 ( e^(-0.2 t) - e^(-1.2 t) ), with t in hours. It only works while it is above 2 mg/L. To find when it crosses that level, solve g(t) = C(t) - 2 = 0.
%[text] **E1.** Write `g` as an anonymous function and evaluate it at t = 8 hours.
g = @(t) NaN*t;               % E1: your g(t)
g_at_8 = g(8)
%%
%[text] **E2.** Write `dg`, the central-difference derivative of `g`, with h = 1e-6. Evaluate it at t = 8.
dg = @(t) NaN*t;              % E2: central difference of g
dg_at_8 = dg(8)
%%
%[text] **E3.** Run Newton's method on `g` from t = 8 hours, with a tolerance of 1e-10 on the relative approximate error and at most 50 iterations. Store the root and the number of iterations.
t_new = 8;
% E3: edit the code between these lines (use as many lines as you need)
% ------------------------------------------- %

% ------------------------------------------- %
t_late = NaN
E3_iterations = NaN
%%
%[text] **E4.** Check your answer with `fzero` (from the same starting point).
t_fzero = NaN
%%
%[text] **E5.** Now start Newton's method from t = 0.5 hours instead. Which root does it find?
% E5: your Newton loop from t = 0.5

t_early = NaN
%%
%[text] **E6.** For how many hours is the drug above 2 mg/L?
hours_above = NaN
%%
%[text] **E7.** Try starting from t = 1.8 hours, near the peak of C. What happens, and why? (Hint: what is the slope of C at its peak?)
E7 = "";
%%
%[text] # Part B. The frequency domain
%[text] ## F. Signals as a sum of frequencies
%[text] Any sampled signal can be written as a sum of sine waves of different frequencies, each with its own amplitude and phase. The **discrete Fourier transform** (DFT) finds those amplitudes and phases, and the **fast Fourier transform** (FFT) is the fast way to compute it. In MATLAB, `X = fft(x)` returns `N` complex numbers for `N` samples.
%[text] What the elements of X mean:
%[text] - Element k (counting from 1) belongs to the frequency (k-1) times fs/N. So the spacing of the frequencies, the **frequency resolution**, is df = fs/N = 1/(duration). A longer recording gives a finer resolution.
%[text] - The first element is 0 Hz (the mean). The frequencies go up to the **Nyquist frequency** fs/2 in the middle of X. The second half holds the **negative** frequencies, which for a real signal mirror the positive ones. `fftshift(X)` moves them to the front so that 0 Hz is in the center.
%[text] - `abs(X)` is the size of each component and `angle(X)` its phase. \
%[text] The **single-sided amplitude spectrum** turns X into the amplitudes of the sine waves, for 0 to fs/2. For an even N:
%[text] `P = abs(X) / N;`
%[text] `P = P(1:N/2+1);`
%[text] `P(2:end-1) = 2 * P(2:end-1);     % the negative frequencies carry the other half`
%[text] `f = (0:N/2) * fs / N;`
%[text] ### Example
fs = 100;                              % samples per second
t = 0:1/fs:2-1/fs;                     % 2 s, so N = 200 and df = 0.5 Hz
x = 2*sin(2*pi*5*t) + 0.5*sin(2*pi*12*t);
N = numel(x);
X = fft(x);
P = abs(X) / N;
P = P(1:N/2+1);
P(2:end-1) = 2 * P(2:end-1);
f = (0:N/2) * fs / N;
plot(f, P)
xlabel('frequency (Hz)')
ylabel('amplitude')
title('Peaks of height 2 at 5 Hz and 0.5 at 12 Hz')
%%
%[text] # Your turn
%[text] **F1.** An EEG channel is recorded at fs = 250 Hz for 4 s. How many samples are there, what is the frequency resolution, and what is the highest frequency the FFT can show?
F1_N = NaN;
F1_df = NaN;
F1_nyquist = NaN;
%%
%[text] **F2.** A finger photoplethysmogram (PPG, the pulse oximeter signal) is modeled below: the pulse, its second harmonic and a slow breathing wave. Compute its single-sided amplitude spectrum `P_ppg` and frequency axis `f_ppg`, and plot it.
fs_ppg = 50;
t_ppg = 0:1/fs_ppg:20-1/fs_ppg;
ppg = 1.5*sin(2*pi*1.25*t_ppg) + 0.4*sin(2*pi*2.5*t_ppg) + 0.2*sin(2*pi*0.25*t_ppg);
P_ppg = NaN
f_ppg = NaN
%%
%[text] **F3.** Use `max` on `P_ppg` to find the dominant frequency and its amplitude. Convert the frequency to a heart rate in beats per minute.
f_dominant = NaN
amp_dominant = NaN
heart_rate_bpm = NaN
%%
%[text] **F4.** Find the breathing rate in breaths per minute: the largest peak below 0.5 Hz. (Logical indexing helps: keep only the part of `P_ppg` where `f_ppg < 0.5`, but leave out 0 Hz.) In practice you would use `findpeaks` from the Signal Processing Toolbox (Lecture 13.2), which lists every peak at once; here you use `max` to see how it works.
breaths_per_min = NaN
%%
%[text] **F5.** If the PPG had been recorded for only 2 s, what would the frequency resolution be? Could the FFT then tell a pulse of 1.25 Hz from one of 1.5 Hz?
F5_df = NaN;
F5 = "";
%%
%[text] ### Complex values and the two transposes
%[text] Every element of an FFT is a complex number a + bi. Four functions take one apart: `real(z)` is a, `imag(z)` is b, `abs(z)` is the size sqrt(a^2 + b^2), and `angle(z)` is the phase in radians, the direction of the arrow from 0 to z. `conj(z)` is the **complex conjugate** a - bi: the same size, with the sign of the imaginary part (and of the phase) flipped. For a real signal, the FFT value at a negative frequency is the conjugate of the value at the matching positive frequency.
%[text] This matters the moment you turn an FFT row into a column. For a complex array, the apostrophe `X'` is the **conjugate transpose**: it transposes **and** flips the sign of every imaginary part. `X.'` (dot apostrophe) only transposes. On real arrays the two give the same result, which is why `'` has been safe so far. On an FFT, `'` quietly reverses every phase, so use `.'` (or `X(:)` to make a column).
%[text] ### Example
z_ex = [3+4i, 1-2i];
with_apostrophe = z_ex'
with_dot_apostrophe = z_ex.'
z1_parts = [real(z_ex(1)) imag(z_ex(1)) abs(z_ex(1)) angle(z_ex(1))]
z1_conjugate = conj(z_ex(1))
%%
%[text] # Your turn
%[text] **F6.** `X4` is the FFT of a 4-sample snippet of a pressure signal. Turn it into a column `X4_col` that holds **the same** complex values. Then store the real part, the imaginary part and the phase (in radians) of its second element, the 1-cycle component, in the row `X4_parts = [real imag phase]`.
X4 = fft([1 2 0 -1])
X4_col = NaN
X4_parts = NaN
%%
%[text] ## G. Yanny or Laurel?
%[text] In 2018 a short audio clip split the internet: some people heard "Laurel" and others "Yanny". The same recording carries both. "Laurel" lives mostly in the low frequencies and "Yanny" in the high ones, so your ears, your age (high-frequency hearing fades with age) and your speakers decide which one wins. The spectrum shows this directly, and a filter can pull the two apart.
%[text] **Filtering by masking.** Take the FFT, multiply it by a **mask** of 1s (keep) and 0s (remove), and transform back with `ifft`. The mask must treat each negative frequency like its positive twin, or the result is no longer real. So build a signed frequency for every element of X and test its absolute value:
%[text] `f_all = (0:N-1) * fs / N;`
%[text] `f_all(f_all >= fs/2) = f_all(f_all >= fs/2) - fs;     % second half = negative frequencies`
%[text] `keep = abs(f_all) < 1000;                              % a low-pass mask`
%[text] `y = real(ifft(X .* keep));`
%[text] (`real` removes tiny imaginary parts left over from round-off.)
%[text] The file below is the original 2018 recording (about 1 second, sampled at 44.1 kHz). `audioread` returns the samples as a column, so we turn it into a row.
[audio, fs_audio] = audioread(fullfile('data', 'HW10', 'hw10_yanny_laurel.wav'));
audio = audio';
% sound(audio, fs_audio)      % remove the % to listen
%%
%[text] # Your turn
%[text] **G1.** How many samples does the clip have, and how long is it in seconds?
N_audio = NaN
duration_audio = NaN
%%
%[text] **G2.** Compute `X_audio`, the FFT, and the single-sided amplitude spectrum `P_audio` with its frequency axis `f_audio`. Plot it.
X_audio = NaN;
P_audio = NaN;
f_audio = NaN;
%%
%[text] **G3.** Find the dominant frequency of the whole clip, and the dominant frequency above 1500 Hz.
f_peak_all = NaN
f_peak_high = NaN
%%
%[text] **G4.** What fraction of the clip's power lies below 1000 Hz? Power goes as amplitude squared: divide the sum of `P_audio.^2` below 1000 Hz by the sum over all frequencies.
low_power_fraction = NaN
%%
%[text] **G5.** Build the signed frequency vector `f_all` for all `N_audio` elements of `X_audio`. Then make two filtered clips by masking: `laurel_part` keeps |f| < 1000 Hz and `yanny_part` keeps |f| > 1500 Hz.
f_all = NaN;
laurel_part = NaN;
yanny_part = NaN;
%%
%[text] **G6.** Compute the RMS (root mean square, `sqrt(mean(x.^2))`) of each filtered clip.
rms_laurel = NaN
rms_yanny = NaN
%%
%[text] **G7.** Plot the original clip and the two parts against time, in three graphs one above the other (`subplot(3,1,k)`). Listen to the parts with `sound` if you can. How do the two parts differ, in time and in pitch?
% G7: edit the code between these lines (use as many lines as you need)
% ------------------------------------------- %

% ------------------------------------------- %
G7 = "";
%%
%[text] **G8.** Explain in your own words why two people can hear different words in the same recording.
G8 = "";
%%
%[text] ## H. Cleaning up an ECG
%[text] ECG electrodes pick up the 60 Hz hum of the mains wiring, and breathing and movement make the baseline wander slowly. Both are easy to spot in the spectrum, because the heart's own signal sits mostly between about 0.5 and 40 Hz.
%[text] In practice you would design a filter with the Signal Processing Toolbox (`butter` + `filtfilt`, `designfilt`, `lowpass`; Lecture 13.2). Here you build the two simplest filters yourself, to see what a filter does:
%[text] - **Masking** the FFT, as in section G: exact and simple when you have the whole recording.
%[text] - A **moving average** works sample by sample, so it also works live on a monitor. Each output is the mean of the last M inputs: `y = filter(ones(1, M)/M, 1, x)`. That is an FIR (finite impulse response) filter with M equal weights. It is a low-pass filter, and it completely removes any frequency that fits a whole number of cycles into M samples: fs/M, 2 fs/M, and so on. `filter` delays the output by (M-1)/2 samples; `conv(x, ones(1, M)/M, 'same')` gives the same averages without the delay. \
%[text] The file holds the noisy `ecg` (in mV), its sampling rate `fs_ecg`, and `ecg_clean`, the same ECG without any noise, to compare with.
load(fullfile('data', 'HW10', 'hw10_ecg.mat'))
t_ecg = (0:numel(ecg)-1) / fs_ecg;
plot(t_ecg, ecg)
xlim([0 3])
xlabel('time (s)')
ylabel('ECG (mV)')
%%
%[text] # Your turn
%[text] **Thread (ECG):** this is the noisy 10-second ECG you plotted in Homework 3.1; in Homework 5.1 you counted beats in its clean version. Now you clean it yourself.
%[text] **H1.** Compute the FFT `X_ecg`, the single-sided amplitude spectrum `P_ecg` and its axis `f_ecg`. Plot the spectrum from 0 to 100 Hz.
X_ecg = NaN;
P_ecg = NaN;
f_ecg = NaN;
%%
%[text] **H2.** Find the strongest peak above 5 Hz, and its amplitude.
f_noise = NaN
amp_noise = NaN
%%
%[text] **H3.** Find the heart rate from the spectrum: the strongest peak between 0.8 and 2 Hz, in beats per minute.
ecg_heart_rate_bpm = NaN
%%
%[text] **H4.** Remove the hum by masking: zero every element of `X_ecg` with 59 < |f| < 61 Hz and transform back. Then check the result: compute its single-sided spectrum and the amplitude left at 60 Hz. `notch_works` should be `true` when that amplitude is below 0.01 mV.
ecg_notched = NaN;
amp60_notched = NaN
notch_works = NaN
%%
%[text] **H5.** The sampling rate is 600 Hz. What length M of moving average removes 60 Hz completely?
M_ma = NaN
%%
%[text] **H6.** Filter the original `ecg` with that moving average using `filter`. Check the amplitude left at 60 Hz as in H4.
ecg_ma = NaN;
amp60_ma = NaN
ma_works = NaN
%%
%[text] **H7.** Compare the tallest R wave in `ecg_clean`, `ecg_notched` and `ecg_ma` (use `max`). The two filtered signals still carry the baseline wander, which adds up to 0.15 mV to them, so only compare the filtered ones with each other. Which filter flattened the R waves?
r_clean = max(ecg_clean)
r_notched = NaN
r_ma = NaN
%%
%[text] **H8.** Plot the first 3 s of `ecg`, `ecg_notched` and `ecg_ma` on one graph with a legend. Give one advantage of each filter.
% H8: edit the code between these lines (use as many lines as you need)
% ------------------------------------------- %

% ------------------------------------------- %
H8 = "";
%%
%[text] **H9.** The baseline still wanders in `ecg_notched`. Which frequencies would you mask to remove the wander, and what would you lose if you masked too much?
H9 = "";
%%
%[text] ## I. Wrap up
%[text] **I1.** What was the most confusing part of this homework?
I1 = "";
%%
%[text] ## Check and submit
%[text] Press **Run** to run the whole file from top to bottom. The line below checks your answers and lists each one as correct, wrong or blank.
%[text] A few seconds after the run finishes, a PDF of it is saved in this week's homework folder, next to this file. Watch the Command Window for the "Saved" message. Fix what is wrong and press **Run** again as often as you like. Every run saves a new PDF, and each PDF ends with the history of all your runs. Upload the newest PDF to Canvas.
%[text] **Grading:** 80% for completion (a full, honest attempt at every question) and 20% for correctness.
check_HW10_1
fprintf('done!!\n')

%[appendix]{"version":"1.0"}
%---
%[metadata:view]
%   data: {"layout":"inline","rightPanelPercent":40}
%---
