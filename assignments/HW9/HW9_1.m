%[text] # Homework 9.1 - Errors, sampling, quantization, interpolation and integration
%[text] Every number a computer gives you is an approximation. This week you measure how good an approximation is, see what happens to a biomedical signal when it is sampled and stored in bits, and then use two classic numerical methods: interpolation, to estimate a value between measurements, and the trapezoid rule and Simpson's 1/3 rule, to integrate measured data.
%[text] **Goal:** calculate true and approximate errors and the number of significant digits you can trust, tell round-off error from truncation error (and get a Maclaurin polynomial with `taylor`), judge with the condition number how many digits of a linear system's solution you can trust, convert between base 10 and binary, choose a sampling rate and an ADC bit depth for a signal, interpolate with Newton's divided differences and `interp1`, and integrate with the trapezoid rule, `trapz` and Simpson's 1/3 rule.
%[text] **Accompaniment:** Lecture 11.1 (Introduction to Numerical Methods), Lecture 12.1 (Errors continued, sampling and quantization) and Lecture 12.2 (Interpolation and integration). Part 1 is sections A to E; Part 2 is sections F to H. Everything you need to read is in this file.
%[text] **How to work:** each section has a short explanation and an example to run, followed by questions. Click inside a section and press **Ctrl+Enter** (**Cmd+Enter** on a Mac) to run only that section. Replace every `NaN` with your own code and type written answers between the quotes `""`. Where a question says "predict", write your prediction **before** you run the section or read on. This is a week-long assignment, so do a few sections at a time.
%[text] Remember to save your progress as you go!
% Ignore this: it is just code that sets up MATLAB for your homework. Run it every time you start working on your homework.
clear; close all; clc;
course_setup;   % finds your course folder and sets MATLAB up
%%
%[text] # Part 1: Errors, sampling and quantization
%[text] ## A. Measuring error
%[text]
%[text] A numerical method gives an **approximation**. To judge it you need to measure the error. There are four measures, and you will use all of them for the rest of the course.
%[text] - **True error:** E\_t = true value - approximate value. It has the units of the answer.
%[text] - **Relative true error:** e\_t = E\_t / true value, usually written as a percentage (times 100). It tells you how bad the error is compared with the size of the answer.
%[text] - **Approximate error:** E\_a = present approximation - previous approximation. Use it when you do not know the true value, which in real problems is almost always.
%[text] - **Relative approximate error:** e\_a = E\_a / present approximation, times 100 for a percentage. \
%[text] We usually report the **absolute** value, written |e\_a|. An iterative method (bisection, Newton-Raphson, adding more terms of a series) stops when |e\_a| falls below a tolerance e\_s that you choose.
%[text] **Significant digits.** If |e\_a| <= 0.5 x 10^(2-m) %, then at least **m** significant digits of the answer are correct. Solving for m gives `m = floor(2 - log10(2*abs(ea_pct)))`. Going the other way, if you need m correct digits, set the tolerance to `0.5 * 10^(2-m)` percent.
%[text] ### Example
%[text] A drug is cleared from the blood so that the fraction left after t hours is e^(-kt). The Maclaurin series of e^x is 1 + x + x^2/2! + x^3/3! + ... . Each extra term improves the approximation. The loop adds one term at a time and stores every partial sum.
x = -0.5;                       % a different x from the questions below
n_terms = 6;
partial = zeros(1, n_terms);
partial(1) = 1;                 % the first term, x^0/0!
for n = 2:n_terms
    partial(n) = partial(n-1) + x^(n-1) / factorial(n-1);
end
partial
true_value = exp(x)
Et_example = true_value - partial(3)
ea_example_pct = abs((partial(4) - partial(3)) / partial(4)) * 100
%%
%[text] # Your turn
%[text] A patient's drug is cleared with k = 0.35 per hour. The fraction of the dose left after t = 2 hours is e^(-0.7). The vector `series_sum` below holds the first 9 partial sums of the Maclaurin series for x = -0.7: `series_sum(n)` uses n terms.
x_drug = -0.7;
series_sum = cumsum(x_drug .^ (0:8) ./ factorial(0:8))
true_fraction = exp(x_drug)
%[text] **A1.** Using the 4-term approximation, find the true error and the absolute relative true error in percent.
A1_true_error = NaN
A1_rel_true_pct = NaN
%%
%[text] **A2.** Now pretend you do not know the true value. Find the approximate error and the absolute relative approximate error in percent when you go from 4 terms to 5 terms (the 5-term sum is the present approximation).
A2_approx_error = NaN
A2_rel_approx_pct = NaN
%%
%[text] **A3.** Using your answer to A2, how many significant digits of the 5-term answer are at least correct? Use the formula from the reading.
A3_sig_digits = NaN
%%
%[text] **A4.** What tolerance e\_s (in percent) guarantees at least 4 correct significant digits?
A4_tolerance_pct = NaN
%%
%[text] **A5.** Write a `while` loop that keeps adding terms of the series for x = -0.7 until |e\_a| is below 0.05 %. Store the number of terms it needed in `A5_terms_needed` and the final approximation in `A5_estimate`. (Hint: start with 1 term and an error of 100 %, so the loop runs at least once.)
A5_terms_needed = NaN
A5_estimate = NaN
%%
%[text] **A6.** Two glucose meters are tested. Meter 1 reads 95 mg/dL on a 100 mg/dL standard. Meter 2 reads 395 mg/dL on a 400 mg/dL standard. Calculate the absolute relative true error of each in percent, then write the number of the better meter (1 or 2).
A6_meter1_pct = NaN
A6_meter2_pct = NaN
A6_better_meter = NaN;
%%
%[text] **A7.** Both meters have the same true error. Why is the relative error the better way to compare them?
A7 = "";
%%
%[text] **A8.** MATLAB can write a Maclaurin polynomial for you. `taylor` (Symbolic Math Toolbox, in your course license; Lecture 11.1) returns the terms of the series below a given power: `taylor(cos(xs), xs, 'Order', 6)` keeps the terms below xs^6. Store that polynomial for cos in `p_cos`, evaluate it at x = 0.5 with `double(subs(p_cos, xs, 0.5))`, and store the true error cos(0.5) - p(0.5) in `A8_true_error`. Compare it with the error estimate from this section: the approximate error of adding one more term, which is the first term left out, -x^6/6! (given below). They are close because the terms left out shrink so fast that the first one is almost the whole truncation error. (This is the only question in this homework that needs the Symbolic Math Toolbox.)
syms xs
p_cos = NaN;
A8_true_error = NaN
A8_first_left_out = -0.5^6 / factorial(6)
%%
%[text] ## B. Round-off error and truncation error
%[text]
%[text] Errors come from two sources.
%[text] - **Round-off error** comes from storing a number with a limited number of digits. 2/3 cannot be written exactly in decimal, and 0.1 cannot be stored exactly in binary, so the computer keeps the nearest number it can. A computer either **chops** (drops the extra digits) or **rounds** them.
%[text] - **Truncation error** comes from replacing an exact mathematical procedure with an approximate one: stopping an infinite series after a few terms, using a finite step instead of a derivative's limit, or adding up rectangles or trapezoids instead of the exact area. \
%[text] MATLAB stores numbers as **double precision**: about 16 significant decimal digits. `eps` is the gap between 1 and the next number MATLAB can store. Because of round-off, never test two calculated numbers with `==`. Test whether they are close: `abs(a - b) < 1e-10`.
%[text] ### Example
third_chopped = 0.333          % 1/3 stored with 3 significant digits, chopped
roundoff_third = 1/3 - third_chopped
looks_equal = (0.1 + 0.2 == 0.3)
close_enough = abs((0.1 + 0.2) - 0.3) < 1e-10
gap_after_one = eps
%%
%[text] # Your turn
%[text] **B1.** An infusion pump divides 200 mL over 3 hours, so the rate is 200/3 mL/h. The pump's display shows 6 significant digits. Find the round-off error when the display **chops** the extra digits (it shows 66.6666) and when it **rounds** them (it shows 66.6667). Use `200/3` as the true value.
B1_chop_error = NaN
B1_round_error = NaN
%%
%[text] **B2.** Predict whether the loop below ends with `total` exactly equal to 1. Write `true` or `false`. Then run it and look at `is_one` and at the leftover difference.
B2_prediction = NaN;
total = 0;
for k = 1:10
    total = total + 0.1;
end
is_one = (total == 1)
leftover = total - 1
%%
%[text] **B3.** Write a better test than `==` for "total is 1", using a tolerance of 1e-10. It should give `true`.
B3_is_one = NaN
%%
%[text] **B4.** For each case write **1** if the error is mainly truncation error or **2** if it is mainly round-off error.
%[text] - (a) Approximating e^(-0.7) with 4 terms of its Maclaurin series.
%[text] - (b) A heart-rate monitor stores 72.4683 bpm as 72.5 bpm.
%[text] - (c) Estimating the area under a concentration curve with 4 trapezoids. \
B4_a = NaN;
B4_b = NaN;
B4_c = NaN;
%%
%[text] ### Round-off in a linear system: the condition number
%[text] **Thread (linear systems):** you solved the tracer system with `A\b` and `rref` (Homework 4.0) and with your own `gauss_solve` (Homework 7.1). How many digits of that answer can you trust? The numbers in b are measured, so they carry small errors, and the computer adds round-off at every step. The **condition number** `cond(A)` says how much a small relative error in b can be magnified in x:
%[text] relative change in x <= cond(A) x relative change in b
%[text] - cond(A) near 1: **well-conditioned**. Small errors stay small.
%[text] - cond(A) large: **ill-conditioned**. The matrix is nearly singular (its rows are nearly multiples of each other, as in Homework 4.0), and a tiny change in b can move x a long way.
%[text] - Rule of thumb: you can lose up to about log10(cond(A)) significant digits. Double precision keeps about 16, so with cond(A) = 1e10 only about 6 digits of x can be trusted. \
%[text] `hilb(n)`, the Hilbert matrix (element (i, j) is 1/(i + j - 1)), is a classic ill-conditioned matrix.
%[text] ### Example
A = [4 -1 -1; -1 3 -1; -1 -1 5];
b = [30; 10; 40];
A_bad = [1 1; 1 1.0001];
cond_tracer = cond(A)
x_bad = A_bad \ [2; 2.0001]
%%
%[text] **B5.** Store the condition numbers of `A`, `A_bad` and `hilb(8)` in one row, `conds`, in that order.
conds = NaN
%%
%[text] **B6.** A sensor reading in the second equation of the `A_bad` system changes from 2.0001 to 2.0002 (`b_bad2` below), a change of about 0.004 %. Solve the system again for `x_bad2`, then compute the **magnification**: the relative change of x divided by the relative change of b, `(norm(x_bad2 - x_bad) / norm(x_bad)) / (norm(b_bad2 - b_bad) / norm(b_bad))`. Compare it with `cond(A_bad)`.
b_bad = [2; 2.0001];
b_bad2 = [2; 2.0002];
x_bad2 = NaN;
magnification = NaN
%%
%[text] **B7.** Use the rule of thumb: how many significant digits might you lose solving a system with `hilb(8)`? The lines after it test this: they solve a system whose exact answer is all ones and print how many digits came out right.
digits_lost_hilb8 = NaN
H8 = hilb(8);
x_hilb = H8 \ (H8 * ones(8, 1));
digits_right = -log10(norm(x_hilb - ones(8, 1)) / norm(ones(8, 1)))
%%
%[text] ## C. Binary numbers
%[text]
%[text] A computer stores every number in **binary** (base 2), using only the digits 0 and 1, called **bits**. In base 10 each place is worth a power of 10; in base 2 each place is worth a power of 2. So (1011) in base 2 is 1x8 + 0x4 + 1x2 + 1x1 = 11.
%[text] **Base 10 integer to binary:** divide by 2 and keep the remainder. Repeat with the quotient until the quotient is 0. The remainders, read from the **last to the first**, are the bits. For 11: 11/2 = 5 r 1, 5/2 = 2 r 1, 2/2 = 1 r 0, 1/2 = 0 r 1, so 11 = (1011) in base 2.
%[text] **Base 10 fraction to binary:** multiply by 2 and keep the digit before the point. Repeat with the part after the point until it is 0. Read the digits from the **first to the last**. For 0.375: 0.75 -> 0, 1.5 -> 1, 1.0 -> 1, so 0.375 = (0.011) in base 2. Many fractions, such as 0.1, never reach 0: their binary form goes on for ever, and the computer must cut it off. That is where the round-off error in section B came from.
%[text] With N bits you can write 2^N different whole numbers, from 0 to 2^N - 1.
%[text] MATLAB's `dec2bin(11)` gives the text `'1011'`, and `bin2dec('1011')` gives 11. Use them to check your hand work.
%[text] ### Example
%[text] The loop below does the division method for 11. `rem(N, 2)` is the remainder and `floor(N/2)` is the quotient. `fliplr` reverses the order at the end.
N = 11;
bits = [];
while N > 0
    bits(end+1) = rem(N, 2);
    N = floor(N / 2);
end
bits = fliplr(bits)
check = dec2bin(11)
%%
%[text] # Your turn
%[text] **C1.** By hand, convert 37 to binary. Type the bits as a row vector of 0s and 1s, most significant bit first, for example `[1 0 1 1]`.
C1_bits_37 = NaN
%%
%[text] **C2.** A pulse oximeter sends a heart rate of 75 bpm to a phone as a binary number. Copy the example loop and change it to convert 75. Store the bits in `C2_bits_75`.
C2_bits_75 = NaN
%%
%[text] **C3.** Convert (110111) in base 2 to base 10. Do it by multiplying each bit by its power of 2 and adding (you may write it as one line of MATLAB with `.*` and `sum`).
C3_decimal = NaN
%%
%[text] **C4.** Convert 0.625 to binary with the multiply-by-2 method. Type the bits after the binary point as a row vector, for example 0.375 would be `[0 1 1]`.
C4_fraction_bits = NaN
%%
%[text] **C5.** How many different values can a 12-bit number hold, and what is the largest whole number it can hold?
C5_values_12bit = NaN
C5_largest_12bit = NaN
%[text] You practiced counting the bits a number needs, adding in binary and overflow in Homework 1.1; the same limits come back with the ADC codes in section E.
%%
%[text] ## D. Sampling and aliasing
%[text]
%[text] A real signal, such as the voltage of the heart, is continuous in time. A computer can only store it at separate instants. **Sampling** means measuring the signal every T\_s seconds. T\_s is the **sampling period** and f\_s = 1/T\_s is the **sampling rate** in hertz (samples per second).
%[text] - A recording of length L seconds at f\_s Hz holds L x f\_s samples.
%[text] - **Nyquist rule:** to capture a frequency f you must sample faster than 2f. Half the sampling rate, f\_s/2, is the **Nyquist frequency**: the highest frequency the samples can represent.
%[text] - A frequency above f\_s/2 does not disappear. It shows up as a false lower frequency. This is **aliasing**. A frequency f sampled at f\_s appears at `abs(f - fs*round(f/fs))`. \
%[text] Clinical ECG content goes up to about 150 Hz, and mains wiring adds a 60 Hz hum. Diagnostic ECG machines sample at 500 Hz or more.
%[text] ### Example
%[text] `ecg_model` below is a made-up ECG with a beat every 0.8 s (75 bpm): a small P wave, a tall narrow R wave (the peak of the QRS complex) at 0.31 s into each beat, and a T wave. It is a function handle, so you can sample it at any times you like. The plot compares 500 Hz with 40 Hz sampling.
ecg_model = @(t) 0.15*exp(-((mod(t,0.8)-0.12)/0.025).^2) + 1.0*exp(-((mod(t,0.8)-0.31)/0.01).^2) + 0.30*exp(-((mod(t,0.8)-0.55)/0.04).^2);
fs_fast = 500;
t_fast = 0:1/fs_fast:2;
t_slow = 0:1/40:2;
clf
plot(t_fast, ecg_model(t_fast), 'b-', t_slow, ecg_model(t_slow), 'ro-')
xlabel('Time (s)')
ylabel('ECG (mV)')
legend('500 Hz', '40 Hz')
title('The same heartbeat sampled at two rates')
%%
%[text] # Your turn
%[text] **Thread (ECG):** the ECG files you loaded in Homeworks 3.1 and 5.1 were sampled at 250 and 600 Hz. This section asks why those rates, and what is lost at a lower one.
%[text] **D1.** A Holter monitor samples the ECG at 250 Hz. What is the sampling period in seconds, and how many samples does it store in a 24-hour recording?
D1_period_s = NaN
D1_samples_24h = NaN
%%
%[text] **D2.** What is the Nyquist frequency of the 250 Hz monitor? What is the lowest sampling rate that could capture ECG content up to 150 Hz?
D2_nyquist_hz = NaN
D2_min_fs_hz = NaN
%%
%[text] **D3.** A cheap wearable samples at 50 Hz. Predict the frequency at which the 60 Hz mains hum will appear in its recording, then calculate it with the aliasing formula.
D3_prediction = NaN;
D3_alias_hz = NaN
%%
%[text] **D4.** Show that the samples cannot tell the two apart. Sample `sin(2*pi*60*t)` and `sin(2*pi*D3_alias_hz*t)` at the times `t_50` below and find the largest difference between them. (It should be tiny: only round-off.)
t_50 = 0:1/50:1;
hum_samples = NaN;
alias_samples = NaN;
D4_max_difference = max(abs(hum_samples - alias_samples))
%%
%[text] **D5.** Sample `ecg_model` from 0 to 2 s at 500 Hz and at 40 Hz. Find the largest sample in each recording.
D5_peak_500 = NaN
D5_peak_40 = NaN
%%
%[text] **D6.** The R wave really reaches 1 mV. Why does the 40 Hz recording miss most of it, even though the heart only beats 1.25 times a second?
D6 = "";
%%
%[text] ## E. Quantization and bit depth
%[text]
%[text] After sampling, each value must be stored with a fixed number of bits. The **analog-to-digital converter** (ADC) splits its input range into 2^N levels, where N is its **bit depth**, and rounds each sample to the nearest level. This rounding is **quantization**, and it is a round-off error.
%[text] - Number of levels: 2^N.
%[text] - **Resolution** (step size): q = input range / 2^N.
%[text] - Largest quantization error: q/2, because a sample is never more than half a step from a level.
%[text] - Each extra bit doubles the number of levels and halves the error. \
%[text] To quantize a signal `x` into levels that start at `x_min`: `xq = round((x - x_min)/q)*q + x_min`.
%[text] ### Example
%[text] A 3-bit ADC with an input range of -2 to 2 mV has 8 levels, 0.5 mV apart.
adc_min = -2;
adc_max = 2;
bits_ex = 3;
q_ex = (adc_max - adc_min) / 2^bits_ex
ecg_3bit = round((ecg_model(t_fast) - adc_min) / q_ex) * q_ex + adc_min;
clf
plot(t_fast, ecg_model(t_fast), 'b-', t_fast, ecg_3bit, 'r-')
xlabel('Time (s)')
ylabel('ECG (mV)')
legend('true signal', '3-bit ADC')
%%
%[text] # Your turn
%[text] Use the same ADC input range, -2 to 2 mV, in every question.
%[text] **E1.** For a 12-bit ADC, how many levels are there, what is the resolution q in mV, and what is the largest quantization error in mV?
E1_levels = NaN
E1_q_mV = NaN
E1_max_error_mV = NaN
%%
%[text] **E2.** A researcher needs a resolution of 0.0005 mV or better. What is the smallest bit depth that gives it? (Hint: you need 2^N >= range/0.0005. Use `log2` and `ceil`.)
E2_bits_needed = NaN
%%
%[text] **E3.** Quantize the 500 Hz ECG `ecg_500` with a 4-bit ADC and with an 8-bit ADC. Find the largest absolute quantization error of each.
ecg_500 = ecg_model(t_fast);
E3_max_error_4bit = NaN
E3_max_error_8bit = NaN
%%
%[text] **E4.** Predict the ratio of the 4-bit error to the 8-bit error before you calculate it, then calculate it from E3. (It will not be exact, because the actual errors depend on where the samples fall.)
E4_prediction = NaN;
E4_ratio = E3_max_error_4bit / E3_max_error_8bit
%%
%[text] **E5.** A file of 24 hours of ECG at 250 Hz with a 12-bit ADC takes 12 bits per sample. How many megabytes is that (1 byte = 8 bits, 1 MB = 10^6 bytes)? In one or two sentences, what is the cost of choosing more bits or a higher sampling rate?
E5_megabytes = NaN
E5 = "";
%%
%[text] # Part 2: Interpolation and integration
%[text] ## F. Interpolation with Newton's divided differences
%[text]
%[text] Blood samples are taken only at a few times. **Interpolation** estimates the value between two measurements by drawing a polynomial through the nearby points. With n + 1 points you can draw a polynomial of order n.
%[text] Newton's **divided-difference** form builds the polynomial one point at a time:
%[text] f\_n(x) = b0 + b1(x - x0) + b2(x - x0)(x - x1) + b3(x - x0)(x - x1)(x - x2) + ...
%[text] The coefficients are **divided differences**:
%[text] - b0 = f(x0)
%[text] - b1 = f\[x1, x0\] = (f(x1) - f(x0)) / (x1 - x0)
%[text] - b2 = f\[x2, x1, x0\] = (f\[x2, x1\] - f\[x1, x0\]) / (x2 - x0)
%[text] - b3 = (f\[x3, x2, x1\] - f\[x2, x1, x0\]) / (x3 - x0), and so on. \
%[text] Order 1 (two points) is **linear** interpolation. Choose points close to the x you want, and on both sides of it. Adding one more point adds one more term and leaves the earlier terms unchanged, so the size of the new term is an approximate error, just like in section A.
%[text] A divided-difference **table** organizes the work: column 1 holds the f values, and each later column holds differences of the column before it. The top row holds b0, b1, b2, ... .
%[text] MATLAB's `interp1(x, y, xq)` interpolates for you: `'linear'` (the default) joins neighbors with straight lines, and `'spline'` uses smooth cubic pieces.
%[text] ### Example
%[text] Plasma concentration (mg/L) of an oral drug, measured at the times below (h). Linear interpolation at t = 0.75 h uses the points at 0.5 h and 1 h.
t_lab = [0 0.5 1 2 4 6 8 12];
c_lab = [0 3.56 5.18 5.80 4.41 3.00 2.02 0.91];
b0 = c_lab(2);
b1 = (c_lab(3) - c_lab(2)) / (t_lab(3) - t_lab(2));
c_075 = b0 + b1*(0.75 - t_lab(2))
check_075 = interp1(t_lab, c_lab, 0.75)
%%
%[text] # Your turn
%[text] The clinic needs the concentration at **t = 3 h**, where there is no sample.
%[text] **F1.** Use linear interpolation between the 2 h and 4 h samples. Find b0, b1 and the estimate at 3 h.
F1_b0 = NaN
F1_b1 = NaN
F1_linear_3h = NaN
%%
%[text] **F2.** Add the 1 h sample as the third point (x0 = 2, x1 = 4, x2 = 1). Find b2 and the quadratic estimate at 3 h. (Notice that b0 and b1 do not change.)
F2_b2 = NaN
F2_quadratic_3h = NaN
%%
%[text] **F3.** Write nested loops that build the full divided-difference table for the four points below. Preallocate `dd_table` as a 4-by-4 matrix of zeros, put the f values in column 1, then fill column j from column j-1 using `dd_table(i,j) = (dd_table(i+1,j-1) - dd_table(i,j-1)) / (tx(i+j-1) - tx(i))`. The top row is then `[b0 b1 b2 b3]`.
tx = [2 4 1 6];
fx = [5.80 4.41 5.18 3.00];
dd_table = NaN
%%
%[text] **F4.** Use the top row of your table, `[b0 b1 b2 b3]`, to find the cubic estimate at t = 3 h:
%[text] f\_3(3) = b0 + b1(3 - x0) + b2(3 - x0)(3 - x1) + b3(3 - x0)(3 - x1)(3 - x2), with x0, x1, x2 = `tx(1)`, `tx(2)`, `tx(3)`.
F4_cubic_3h = NaN
%%
%[text] **F5.** The cubic term is an approximate error for the quadratic estimate. Find the absolute relative approximate error in percent between F2 and F4 (the cubic is the present approximation).
F5_rel_approx_pct = NaN
%%
%[text] **F6.** These data actually come from the model C(t) = 10(e^(-0.2t) - e^(-1.2t)) mg/L, rounded to 2 decimals. Find the true value at 3 h and the absolute relative true error of the **linear** estimate in percent.
F6_true_3h = NaN
F6_linear_rel_true_pct = NaN
%%
%[text] **F7.** Use `interp1` to estimate the concentration at 3 h, first with `'linear'` and then with `'spline'`.
F7_interp1_linear = NaN
F7_interp1_spline = NaN
%%
%[text] **F8.** Why not draw one 7th-order polynomial through all 8 samples and use it everywhere? Plot `polyval(polyfit(t_lab, c_lab, 7), 0:0.05:12)` against the data to see, and describe what you see.
F8 = "";
%%
%[text] ## G. Integration with the trapezoid rule
%[text]
%[text] The **area under the curve** (AUC) of a concentration-time graph measures the total exposure of the body to a drug, in mg·h/L. It is an integral, and with measured data the only way to get it is numerically.
%[text] **Single-segment trapezoid rule.** Replace the curve between a and b by a straight line and take the area of the trapezoid: I = (b - a)(f(a) + f(b))/2.
%[text] **Composite (multiple-segment) trapezoid rule.** Split \[a, b\] into n segments of width h = (b - a)/n and add up n trapezoids:
%[text] I = (h/2) \[f(x0) + 2f(x1) + 2f(x2) + ... + 2f(x\_n-1) + f(x\_n)\]
%[text] Every inside point counts twice because it is shared by two trapezoids. The truncation error shrinks as h^2: **doubling n roughly quarters the error**.
%[text] MATLAB's `trapz(x, y)` applies the trapezoid rule to data, even when the points are not evenly spaced. `cumtrapz(x, y)` gives the running total.
%[text] ### Example
%[text] The model from F6 as a function handle, a single segment from 0 to 12 h, and the exact AUC from calculus.
conc = @(t) 10*(exp(-0.2*t) - exp(-1.2*t));
a = 0;
b_end = 12;
I_single = (b_end - a) * (conc(a) + conc(b_end)) / 2
auc_exact = 10*((1 - exp(-0.2*b_end))/0.2 - (1 - exp(-1.2*b_end))/1.2)
%%
%[text] # Your turn
%[text] **Thread (drug dosing):** you have computed concentration curves since Homework 3.1. The area under one (AUC) is the total drug exposure. The tablet model here is the one from Homeworks 5.1 and 6.1 (same model, different patient); section H redoes the AUC with Simpson's rule.
%[text] **G1.** Find the true error and the absolute relative true error (percent) of the single-segment estimate. Why is it so bad?
G1_true_error = NaN
G1_rel_true_pct = NaN
G1 = "";
%%
%[text] **G2.** Write a `for` loop that applies the composite trapezoid rule to `conc` from 0 to 12 h with n = 4 segments. Then do it again with n = 8.
G2_I4 = NaN
G2_I8 = NaN
%%
%[text] **G3.** Find the true error of each, and the ratio of the n = 4 error to the n = 8 error. Predict the ratio first.
G3_prediction = NaN;
G3_error4 = NaN
G3_error8 = NaN
G3_ratio = NaN
%%
%[text] **G4.** Write a `while` loop that starts at n = 1 and increases n by 1 until the absolute relative true error is below 0.1 %. Store the smallest n that works.
G4_n_needed = NaN
%%
%[text] **G5.** In the clinic you only have the 8 measured samples `t_lab`, `c_lab`, which are unevenly spaced. Use `trapz` to estimate the AUC from 0 to 12 h. Then find its absolute relative true error against `auc_exact` in percent.
G5_auc_data = NaN
G5_rel_true_pct = NaN
%%
%[text] **G6.** Use `cumtrapz` on the samples to find the AUC from 0 to 4 h (the 5th element of the running total).
G6_auc_0_to_4 = NaN
%%
%[text] **G7.** G5 has two sources of error. Name them, and say which kind (truncation or round-off) each one is.
G7 = "";
%%
%[text] ## H. Simpson's 1/3 rule
%[text]
%[text] The trapezoid rule joins the points with straight lines. **Simpson's 1/3 rule** draws a **parabola** (a 2nd-order polynomial) through three equally spaced points instead, and integrates the parabola exactly. A parabola follows a curved graph much better than a line.
%[text] **Single segment.** Use a, the midpoint m = (a + b)/2 and b. With h = (b - a)/2:
%[text] I = (h/3) \[f(a) + 4f(m) + f(b)\] = ((b - a)/6) \[f(a) + 4f(m) + f(b)\]
%[text] The "1/3" in the name is the h/3 in front.
%[text] **Composite (multiple-segment) Simpson's rule.** Split \[a, b\] into n segments of width h = (b - a)/n and fit one parabola to **each pair** of segments, so **n must be even**:
%[text] I = (h/3) \[f(x0) + 4f(x1) + 2f(x2) + 4f(x3) + ... + 2f(x\_n-2) + 4f(x\_n-1) + f(x\_n)\]
%[text] The weights go 1, 4, 2, 4, 2, ..., 4, 1: points with an odd index (the middle of each parabola) get 4, inside points with an even index (shared by two parabolas) get 2.
%[text] The truncation error shrinks as h^4 (the trapezoid's shrinks as h^2), so **doubling n cuts the error about 16 times** once h is small enough. Simpson's rule is even exact for cubics. MATLAB has no built-in Simpson function (`integral` uses a different, adaptive method); you write it yourself.
%[text] ### Example
%[text] One parabola through the three lab samples at 4, 8 and 12 h, against the true area under the model from 4 to 12 h.
conc = @(t) 10*(exp(-0.2*t) - exp(-1.2*t));
a = 0;
b_end = 12;
auc_exact = 10*((1 - exp(-0.2*b_end))/0.2 - (1 - exp(-1.2*b_end))/1.2);
t3 = [4 8 12];
c3 = [4.41 2.02 0.91];
I_simpson_4_12 = (12 - 4)/6 * (c3(1) + 4*c3(2) + c3(3))
I_true_4_12 = integral(conc, 4, 12)
%%
%[text] # Your turn
%[text] **H1.** Apply the single-segment Simpson's rule to `conc` from 0 to 12 h (points 0, 6 and 12 h). Find the estimate and its absolute relative true error in percent against `auc_exact`. Compare it with the single trapezoid in G1.
H1_I_single = NaN
H1_rel_true_pct = NaN
%%
%[text] **H2.** Write a `for` loop that applies the composite Simpson's rule to `conc` from 0 to 12 h with n = 8 segments. Then do it again with n = 16. (Hint: add up the odd-index points and the even-index inside points separately, `for i = 1:2:n-1` and `for i = 2:2:n-2`.)
H2_S8 = NaN
H2_S16 = NaN
%%
%[text] **H3.** Predict the ratio of the n = 8 error to the n = 16 error, then calculate it from the true errors. Then find the composite trapezoid estimate with the same n = 8 (use `trapz(0:1.5:12, conc(0:1.5:12))`, which on evenly spaced points is the same formula) and calculate how many times larger its true error is than Simpson's with n = 8.
H3_prediction = NaN;
H3_ratio = NaN
H3_times_smaller = NaN
%%
%[text] **H4.** What if n is odd? The line below applies the Simpson weights to n = 7 segments without checking. Run it, then find the absolute relative true error of `S7` in percent. Look at which points `y(2:2:end-1)` and `y(3:2:end-2)` pick out of the 8 values: which one is left out? Explain why Simpson's 1/3 rule needs an even number of segments.
n = 7;
h = (b_end - a)/n;
y = conc(a:h:b_end);
S7 = h/3 * (y(1) + 4*sum(y(2:2:end-1)) + 2*sum(y(3:2:end-2)) + y(end))
H4_rel_true_pct = NaN
H4 = "";
%%
%[text] ## I. Wrap up
%[text] **I1.** What was the most confusing part of this homework?
I1 = "";
%%
%[text] ## Check and submit
%[text] Press **Run** to run the whole file from top to bottom. The line below checks your answers and lists each one as correct, wrong or blank.
%[text] A few seconds after the run finishes, a PDF of it is saved in this week's homework folder, next to this file. Watch the Command Window for the "Saved" message. Fix what is wrong and press **Run** again as often as you like. Every run saves a new PDF, and each PDF ends with the history of all your runs. Upload the newest PDF to Canvas.
%[text] **Grading:** 80% for completion (a full, honest attempt at every question) and 20% for correctness.
check_HW9_1
fprintf('done!!\n')

%[appendix]{"version":"1.0"}
%---
%[metadata:view]
%   data: {"layout":"inline","rightPanelPercent":40}
%---
