# BME 3053: Computer Programming for BME (Spring 2027)

This folder holds everything you need for the course: homework, data, readings and practice exams.
You copy it to your computer once with Git, and after that one short command brings in each week's new files.

## Set up (once, in the first class)

1. **Install MATLAB** from <https://software.usf.edu/matlab> if you do not have it yet.
2. **Install Git.**
   - Windows: download it from <https://git-scm.com/download/win> and keep the default options.
   - Mac: open the Terminal app, type `git --version` and press Enter. If Git is missing, your Mac offers to
     install the command line tools; click **Install**.
3. **Check it.** Open a new Command Prompt (Windows) or Terminal (Mac) and type `git --version`.
   You should see a version number.
4. **Copy the course folder to your computer** (this is called cloning). In the same window, type:

       cd Documents
       git clone https://github.com/theUDL/bme3053-2027-spring.git

   You now have a folder `Documents/bme3053-2027-spring`. Keep it there: do not put it inside OneDrive,
   iCloud, Google Drive or Dropbox, and do not rename the folders inside it.
5. **Open it in MATLAB.** Start MATLAB (restart it if it was open while you installed Git). Use the path bar
   at the top to go to the `bme3053-2027-spring` folder. You are in the right place when you see the
   `assignments` folder in the Files panel.
6. Open `assignments/HW1/HW1_0.m` and press **Run**.

## Working on a homework

Open the homework file from the `assignments` folder and press **Run**. Its first lines find the course
folder, move MATLAB into it and tell MATLAB where the course files are, so you always work inside
`bme3053-2027-spring`. If MATLAB asks "Change Folder" or "Add to Path", either choice is fine.

Keep the homework files where they are. A homework that is copied or moved out of the course folder cannot
find its data or its checker, and MATLAB will say that it cannot find the course folder.

You can also set MATLAB up yourself at any time: go to the `bme3053-2027-spring` folder and type `activate`
in the Command Window.

**Chapter homework (HW n.0) PDFs:** each starter script ends with a `%% Submit` section that calls
`submit_pdf`. Press **Run** and it saves a PDF of your script, with its output and figures, next to the script.
Upload that PDF to Canvas.

## Every week: get the new files

With `bme3053-2027-spring` as your current folder in MATLAB, type this in the Command Window:

    !git pull

(The same command without the `!` works in a Terminal or Command Prompt that is inside the course folder.)

`git pull` adds the new homework, data and readings. Your own answers in earlier homework files stay as you
left them. If `git pull` prints an error instead of a list of new files, copy the message and bring it to the
TA or to office hours. Do not delete the folder and start again, because that would delete your work.

## What is in the folder

| Folder | What it holds |
|---|---|
| `assignments/HWn/` | Each homework. You write your answers in these files. |
| `data/` | Data files the homework loads. |
| `readings/` | Textbook chapters and numerical-methods primers. |
| `practice/` | Practice exams. |
| `docs/` | Other course documents. |

## Handing in homework

Each homework file says what to upload to Canvas. For most of them it is the PDF that is saved in the
homework's folder when you run the whole file.
