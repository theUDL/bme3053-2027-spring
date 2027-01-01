# Final Project Topics

Each topic has a question, a data file in `data/Project/`, and notes on what each of the six steps could
mean for these data. The notes say **what** to find, not **how**: the methods are yours to choose and explain.

---

## Topic 1: Drug levels after a dose

**Question.** Is the drug cleared more slowly in patients with reduced kidney function, and how much more drug
are they exposed to?

**Data.** `project1_drug_levels.csv`: 12 patients, each given one 500 mg IV dose. Blood was drawn at 0.25, 0.5,
1, 1.5, 2, 3, 4, 6, 8, 12, 16 and 24 h (unequal steps). A few samples were lost in the lab (`NaN`).

| Column | Meaning |
|---|---|
| `patient` | 1 to 12 |
| `kidney_function` | `normal` (patients 1-6) or `reduced` (patients 7-12) |
| `time_h` | time after the dose (h) |
| `conc_mg_L` | drug concentration in the blood (mg/L) |

**Steps.**

1. Load the table and split it by patient and by group.
2. Fill the lost samples. After one IV dose the level falls exponentially (Lectures 4.1 and 12.1), so think
   about what you interpolate.
3. The area under the concentration curve (AUC, mg·h/L) is the total drug exposure. Find it for each patient.
4. The elimination rate is k = −(dC/dt)/C. Find dC/dt and k; the half-life is ln 2 / k.
5. Compare half-life and AUC between the two groups. Also: a straight-line least-squares fit of log C against t
   gives k another way. Do the two agree?
6. Plot the concentration curves of both groups (a log scale may help) and the comparison.

---

## Topic 2: Continuous glucose monitor

**Question.** On day 2 the patient started a medication. Did the rise in glucose after meals change, and is the
patient's glucose in the target range more of the time?

**Data.** `project2_cgm.csv`: a glucose sensor that reads every 5 minutes for two days. Meals at about 7:30,
12:30 and 18:30. The sensor dropped out four times for 15-60 minutes and missed some single readings (those rows
are missing, so the time steps are not all 5 min).

| Column | Meaning |
|---|---|
| `time_min` | minutes since midnight of day 1 |
| `day` | 1 (before the medication) or 2 (after) |
| `glucose_mg_dL` | glucose (mg/dL) |

**Steps.**

1. Load the table; find the missing readings.
2. Fill the gaps (how long a gap is it reasonable to fill?).
3. Integrate how far, and for how long, glucose stays above 180 mg/dL (mg/dL·min) each day.
4. The rate of change (mg/dL per minute) after each meal: sensors warn when glucose rises faster than about
   2-3 mg/dL/min.
5. Compare day 1 and day 2: mean, SD, coefficient of variation, time in range (70-180 mg/dL), the rise after each
   meal. How many meals do you have to compare, and what does that mean for a test?
6. Plot both days (target range marked) and your comparison.

---

## Topic 3: Doppler blood flow in the carotid artery

**Question.** How do heart rate, peak blood velocity and blood flow per minute change from rest to just after
exercise?

**Data.** `project3_doppler.csv`: blood velocity in the common carotid artery (inner diameter **0.62 cm**) from a
Doppler ultrasound, 30 s at rest and 30 s after exercise. The time stamps are uneven (about 100 per second) and
the signal drops out for about half a second in each recording.

| Column | Meaning |
|---|---|
| `condition` | `rest` or `exercise` |
| `time_s` | time (s) |
| `velocity_cm_s` | blood velocity (cm/s) |

**Steps.**

1. Load the table and split the two conditions.
2. Put each recording on an even time grid (and fill the dropout).
3. The velocity-time integral (VTI, cm) over one heartbeat is how far the blood travels in that beat. Times the
   artery's cross-section area it gives the volume of blood per beat (mL); times the heart rate, flow per minute.
4. The acceleration dv/dt: its sharp peak marks the start of each beat (use it to split the beats), and its size
   is a measure of how forcefully the heart ejects.
5. Compare rest and exercise beat by beat: heart rate, peak velocity, VTI, flow per minute.
6. Plot a few seconds of each recording with the beats marked, and your comparison.

---

## Topic 4: Breathing

**Question.** How do breathing rate, breath size (tidal volume) and the air moved per minute change from rest
to just after exercise?

**Data.** `project4_breathing.csv`: chest volume from a respiratory bellows belt, calibrated in liters, sampled
25 times a second for 2 minutes at rest and 2 minutes after exercise. The belt slipped twice in each recording
(a few seconds of rows are missing), and the baseline drifts slowly.

| Column | Meaning |
|---|---|
| `condition` | `rest` or `exercise` |
| `time_s` | time (s) |
| `volume_L` | chest volume relative to the start (L) |

**Steps.**

1. Load the table and split the two conditions.
2. Fill the missing seconds.
3. Airflow is the derivative of volume (step 4); integrating the inspiratory flow over one breath gives the
   tidal volume, and over a minute, the minute ventilation (L/min).
4. Find the airflow dV/dt (L/s). The noise matters here.
5. Compare rest and exercise breath by breath: rate, tidal volume, minute ventilation, peak flow.
6. Plot a stretch of each recording with the breaths marked, and your comparison.

---

## Topic 5: Heart rate at rest and after exercise

**Question.** How do heart rate and its beat-to-beat variation (which follows breathing at rest) change after
exercise?

**Data.** `project5_heart.csv`: a single-lead ECG sampled at **250 Hz**, 2 minutes at rest and 2 minutes right
after exercise, with baseline wander and noise.

| Column | Meaning |
|---|---|
| `condition` | `rest` or `exercise` |
| `time_s` | time (s) |
| `ecg_mV` | ECG (mV) |

**Steps.**

1. Load the table and split the two conditions.
2. Find the R peaks (step 4). The time between beats (RR interval) is only known at each beat, so its time steps
   are uneven: interpolate the RR series onto an even grid (4 per second is standard).
3. On the even grid, the power of the RR variation in the breathing band (0.15-0.4 Hz) is the area under its
   spectrum (Lecture 13.2) in that band.
4. The QRS complex is the steepest part of the ECG: its slope finds the R peaks.
5. Compare rest and exercise: heart rate, RR interval and its SD, the breathing-band power.
6. Plot the heart rate over time for both recordings, and your comparison.
