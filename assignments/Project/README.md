# BME 3053 Final Project

Your team of three takes one real biomedical measurement and analyses it from start to finish with the methods
from this course, in two phases:

1. **The whole team:** run the **same six steps** (load, interpolate, integrate, differentiate, statistics, plot)
   with a first method at each step, so that the code answers your question from top to bottom.
2. **Each member:** take a **different** step (interpolation, integration, differentiation or statistics), code a
   **second method** for it, and compare the two: how much the answer changes, how the error falls as you refine
   them, and how long they take. Each member writes their own section of the report and presents it.

## Teams and topics

- Teams of **three** (one or two teams of four if the class does not divide by 3). In Lecture 14.1 you can form
  your own team; everyone else is drawn into teams at random. Every member codes and every member presents.
- Five topics, each with its own data set in `data/Project/`. Each team **chooses** its topic; several teams may
  choose the same one. Details are in [topics.md](topics.md).

| # | Topic | Data file |
|---|---|---|
| 1 | Drug levels after a dose: is the drug cleared more slowly when the kidneys work less well? | `project1_drug_levels.csv` |
| 2 | Continuous glucose monitor: did a new medication change the rise after meals? | `project2_cgm.csv` |
| 3 | Doppler blood flow in the carotid artery: how does flow change with exercise? | `project3_doppler.csv` |
| 4 | Breathing: how do breathing rate and depth change with exercise? | `project4_breathing.csv` |
| 5 | Heart rate at rest and after exercise | `project5_heart.csv` |


## The six steps

The data are real-world messy on purpose: samples are missing, the time steps are not all equal, and there is
measurement noise. Each step has more than one reasonable method; part of the work is choosing.

| Step | You choose from (for example) | Where it was taught |
|---|---|---|
| 1. **Load** the data | `readtable`, `readmatrix`, `load` | Lectures 3.1, 4.1, 8.1 |
| 2. **Interpolate** (fill gaps, put the data on an even time grid, estimate values between samples) | linear, Newton divided-difference polynomial, spline or `pchip` with `interp1` | Lecture 12.2 |
| 3. **Integrate** (an area under a curve that answers your question) | trapezoid rule, multiple-segment trapezoid, Simpson's 1/3 rule, `trapz`, `cumtrapz` | Lecture 12.2 |
| 4. **Differentiate** (a rate of change that answers your question) | forward, backward or central differences, `diff`, `gradient`, smoothing first | Lecture 13.1 |
| 5. **Statistics** (compare the two groups or conditions) | mean and SD, least-squares fit, t-test, correlation | Lecture 14.2, Homework 11 |
| 6. **Plot** the results | `plot`, `subplot`, `semilogy`, `errorbar`, `boxchart`, `histogram` | Lectures 4.1, 8.1 |

Things to think about when you choose:

- **Interpolation:** linear is safe; a high-order polynomial through many points oscillates; `pchip` keeps the
  shape and does not overshoot. Do you interpolate the values themselves, or something like log C?
- **Integration:** the trapezoid rule works on uneven steps; Simpson's 1/3 rule needs equal steps and an even
  number of segments. Interpolating onto an even grid first is one way to use Simpson.
- **Differentiation:** noise is amplified by differencing. Central differences are more accurate than forward
  ones; smoothing first (for example `movmean`) can help, but too much smoothing flattens real features.
- **Statistics:** what are your samples (patients, beats, breaths, meals)? How many do you have?
- **Check every step:** compare two methods, compare with a simpler estimate, or check the units.

## Phase 2: each member compares two methods for one step

Each member picks a **different** one of steps 2-5 (a team of four covers all four) and a **second method** for it.
Ready-made alternatives are in [alternatives/](alternatives/README.md); you may use any of them, or another method
from the course if you justify it. Run both methods on your data and compare them.

| Step | Your method vs an alternative (for example) | "Iterations": what you refine | Compare against |
|---|---|---|---|
| 2. Interpolate | linear vs pchip, spline, Newton divided differences, cosine, Lanczos | the spacing of the points you keep (leave every 2nd, 4th, ... sample out) | the samples you left out |
| 3. Integrate | trapezoid vs Simpson's 1/3 | the number of segments n (2, 4, 8, ...) | the most refined result (or the exact value if a model is known) |
| 4. Differentiate | forward vs central differences (with or without smoothing) | the step h (halve it each time) | the most refined result |
| 5. Statistics | a straight-line fit of log C vs a nonlinear fit (`fminsearch`); a t-test vs a bootstrap | fitting iterations, or bootstrap resamples | the converged result |

The **RMS error** of a result vector y against its reference r is `sqrt(mean((y - r).^2))`.

## What you hand in

Three parts, graded separately:

| Part | Share of the project grade | When |
|---|---|---|
| 1. The written report (Word template, submitted as PDF) | **60 %** | Thu 5/6 at 11:59 PM |
| 2. The presentation, in person on the final day | **30 %** | the final, Thu 5/6, 10 a.m.–12 p.m. |
| 3. The code: a zip uploaded to Canvas | **10 %** | Thu 5/6 at 11:59 PM |

### 1. The written report: a short IEEE-style methods paper

Write it in `Final_Report_Template.docx` (in this folder): a two-column paper like an IEEE conference paper,
about 4-8 pages. Replace every gray text in brackets.

| Section | What goes in it |
|---|---|
| Title | your question **and** the comparison, for example "Is the Drug Cleared More Slowly with Reduced Kidney Function? Comparing Methods for Interpolation, Integration and Differentiation" |
| Abstract (150-250 words) | the question, the data, the comparisons you made, the main numbers |
| I. Introduction | the biomedical question, the data, why it matters, and why the steps you compared matter for the answer |
| II. Methods | **A.** the data; **B.** the pipeline: one short table or paragraph naming the method used in each of the six steps, and a **structure chart** of the program (Lecture 16.1); **C., D., E. (F.)** one subsection **per member**, with the member's name: their step, both methods with their equations, why they chose the alternative, and **one** pseudocode or flowchart for that step |
| III. Results | **A.** the answer to your question (figures and tables with units); **B., C., D. (E.)** one subsection **per member**: how much the answer changes with the second method, a plot of the **RMS error against the iterations** for both methods, and the **computing time** of both against the iterations (`timeit`, median of several runs) |
| IV. Conclusions | the answer, with numbers; for each step, which method you would use for these data, and why; the limits |
| Code | "submitted on Canvas" (and the link to your GitHub repository, for the extra credit) |
| References | IEEE style, numbered |

A **sample report** is in `sample_report/sample_report.pdf` (written in the template, on a sixth topic, gait, that
no team can choose). Its code (a main script, one function per step, and one experiment script per member), data
and readme are next to it.

### 2. The code (uploaded to Canvas as a zip)

Start from the files in [starter/](starter/): copy the whole folder, and put your topic's CSV file in it.

- **One function per step:** `step1_load.m`, `step2_interpolate.m`, `step3_integrate.m`, `step4_differentiate.m`,
  `step5_statistics.m` (rename them if you like). Each function file starts with Method / Why / Check comments.
- **The main script** `project_main.m` only **calls** the step functions, in order, and makes the plots at the end.
  It answers your question.
- **One experiment script per member**, for example `experiment_integration.m`: a copy of the main script, but in
  that member's step it runs both methods, with one loop for the RMS error over the iterations and another for the
  computing time, and makes that member's figures. Start from `experiment_template.m`. Copy any functions you use
  from [alternatives/](alternatives/README.md) into your folder.
- A short `readme.txt`: what to run, what it makes, and who wrote which experiment.
- **It must run on the instructor's computer:** zip the folder (scripts, functions and the CSV) and upload it. Use
  only paths built from the script's own folder (`fileparts(mfilename('fullpath'))`, as the starter does), never a
  path on your own computer, and only base MATLAB and the course toolboxes. Test it: unzip it in a new folder and
  run every script.

**GitHub (extra credit, +2 points on the code grade):** keeping the project in a public GitHub repository also
gives you a project to show employers and graduate schools after you graduate. For the extra credit: a public
repository with a README, commits from every member, and its link in the report. One member creates the repository and adds the others as
collaborators; everyone clones it outside the course folder (for example in Documents); each member can work on a
branch for their experiment (`git switch -c experiment-integration`) and merge it into `main` when it runs. The
first push asks you to sign in to GitHub.

### 3. The presentation (in person, the final day)

About **8 minutes plus 2 minutes of questions**; every member presents. Outline:

- the question and the data (1 slide)
- the pipeline: the method used in each step, and your structure chart (1-2 slides)
- each member presents their own comparison: the two methods, why the alternative, how much the answer changes, the
  RMS error against the iterations, the computing time (about 2 slides each)
- the answer to your question, and which methods you would use (1 slide)

**Peer grading:** on the final day everyone grades the other teams' presentations on a printed copy of the
presentation rubric, and hands it in at the end. Your presentation score is **2/3 the instructor's rubric score
+ 1/3 the average of your classmates' scores**.

## How it is graded

**Report (60 points, one grade for the team):** title, abstract and introduction 6; the pipeline and the structure
chart 8; the answer to the question, with units 8; each member's methods (two methods with equations, why the
alternative, pseudocode or a flowchart) 15; each member's results (how the answer changes, the RMS error against the
iterations, the computing time) 18; conclusions 3; template format and references 2.

**Presentation (30 points):** question and data 3; the pipeline and the structure chart 4; each member's methods
and why 8; each member's comparison (how the answer changes, RMS error, timing) 8; conclusion 3; delivery (clear
slides, on time, every member presents, answers questions) 4.

**Code (10 points):** runs on the instructor's computer from the zip and reproduces the report's results 5; one
function per step, a main script that only calls them and plots, and an experiment script per member 3; comments and
the readme 2. **Extra credit:** +2 for the GitHub repository (above).

The full rubrics are attached to the three assignments on Canvas.

## Timeline

- **Tue 4/13 (Lecture 14.1):** project introduction; form teams (your own, or drawn at random); choose a topic;
  copy the starter folder.
- **Tue 4/27 (Lecture 16.1):** structure charts; the sample report shows one now.
- **The final, Thu 5/6, 10 a.m.–12 p.m.:** presentations in person, with peer grading. The report (PDF), the code (zip) and your slides are due on Canvas that night at 11:59 PM.

Keep your topic's CSV file in your project folder, next to `project_main.m`; the starter loads it from its own folder,
so the code runs on any computer. (In the course folder, after `activate`, the same files are in `data/Project/`.)
