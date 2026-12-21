function [mean_dose, frac_none] = hw8_entry_starter(file)
%HW8_ENTRY_STARTER Find the smallest safe dose for every patient in a file. Correct, but very slow.
%
%   [mean_dose, frac_none] = hw8_entry_starter(file)
%
%   file is a text file with a header line and then one line per patient (data/HW8/hw8_patients.csv):
%       id, ka (absorption rate, 1/h), Vmax (fastest elimination rate, mg/L/h), Km (mg/L)
%   Every patient takes one oral dose. The drug moves from the gut (A) into the blood (C) and is
%   cleared by the liver, which slows down at high concentrations (Michaelis-Menten elimination):
%       dA/dt = -ka*A
%       dC/dt =  ka*A - Vmax*C/(Km + C)
%   Doses and A are in mg/L (the dose divided by the volume the drug spreads into).
%   The code steps through 24 hours with Euler's method and finds the peak C for every patient at
%   every candidate dose. A dose is SAFE if its peak is above C_eff (it works) and below C_tox (it
%   is not toxic). Each patient gets the smallest safe dose. The answers:
%       mean_dose   the mean chosen dose over the patients who have a safe dose (mg/L)
%       frac_none   the fraction of patients with no safe dose at all
%
%   There are 4 places in this code that slow it down. Find them and make the code faster
%   WITHOUT changing the answer: your version must return the same mean_dose and frac_none.
%   (The profiler is a good place to start.)

% The settings (keep these exactly as they are)
doses = 1:0.5:12;          % candidate doses, mg/L
C_eff = 5;                 % the peak must be above this to work, mg/L
C_tox = 7;                 % and below this to be safe, mg/L
t_end = 24;                % hours
n_steps = 1200;            % Euler steps

% count the patients
fid = fopen(file);
fgetl(fid);                                    % the header
n = 0;
while ischar(fgetl(fid))
    n = n + 1;
end
fclose(fid);

ok = [];
for i = 1:n
    for j = 1:numel(doses)
        % read this patient's line from the file
        fid = fopen(file);
        fgetl(fid);                            % skip the header
        for skip = 1:i-1
            fgetl(fid);                        % skip the patients before this one
        end
        line = fgetl(fid);
        fclose(fid);
        parts = strsplit(line, ',');
        ka = str2double(parts{2});
        Vmax = str2double(parts{3});
        Km = str2double(parts{4});

        % simulate this patient at this dose
        A = [];
        C = [];
        A(1) = doses(j);
        C(1) = 0;
        for k = 1:n_steps
            dt = t_end / n_steps;
            [dA, dC] = rates(A(k), C(k), ka, Vmax, Km);
            A(k+1) = A(k) + dt * dA;
            C(k+1) = C(k) + dt * dC;
        end

        % is the peak in the safe window?
        peak = 0;
        for k = 1:numel(C)
            if C(k) > peak
                peak = C(k);
            end
        end
        ok(i,j) = peak > C_eff && peak < C_tox;
    end
end

% the smallest safe dose for each patient (NaN if there is none)
chosen = [];
for i = 1:n
    chosen(i) = NaN;
    for j = 1:numel(doses)
        if ok(i,j) && isnan(chosen(i))
            chosen(i) = doses(j);
        end
    end
end
mean_dose = mean(chosen(~isnan(chosen)));
frac_none = mean(isnan(chosen));
end

function [dA, dC] = rates(A, C, ka, Vmax, Km)
% how fast A (gut) and C (blood) change
dA = -absorption(A, ka);
dC = absorption(A, ka) - elimination(C, Vmax, Km);
end

function r = absorption(A, ka)
% drug moving from the gut into the blood
r = ka * A;
end

function r = elimination(C, Vmax, Km)
% drug cleared by the liver
r = Vmax * saturation(C, Km);
end

function f = saturation(C, Km)
% how busy the liver is: near 0 at low C, near 1 at high C
f = C / (Km + C);
end
