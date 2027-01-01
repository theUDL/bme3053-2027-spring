SAMPLE final project: walking speed and stride length (gait)
Team 0: A. Student, B. Student, C. Student

Question: when this subject walks faster, does the stride get longer, quicker, or both, and by how much?
Data: sample_gait.csv (condition, time_s, foot_velocity_m_s, ankle_height_m; 30 s per pace)

How to run (MATLAB R2026b, base MATLAB + Statistics and Machine Learning Toolbox for ttest2):
  Open this folder in MATLAB and run sample_gait_main.m. All paths are relative to the scripts.
  - sample_gait_main.m             the team pipeline (Steps 1-6); prints the stride results, makes sample_figure.png
  - experiment_interpolation.m     A. Student: pchip vs linear; makes sample_member_A.png
  - experiment_integration.m       B. Student: trapezoid vs Simpson's 1/3; makes sample_member_B.png
  - experiment_differentiation.m   C. Student: central vs forward differences; makes sample_member_C.png

Step functions (one file per step): load_gait.m, to_grid.m, find_strikes.m, stride_measures.m, compare_paces.m
Copied from the course's alternatives library: integ_trapezoid.m, integ_simpson13.m, deriv_central.m,
  deriv_forward.m, rms_error.m; time_per_call.m times very fast calls (median of 5 timeit calls).

Who wrote what: the whole team wrote the pipeline; A. Student, B. Student and C. Student each wrote one experiment.
