Here is your roadmap restructured into a folder-by-folder building plan matching your exact directory style.

# 5-loops

Build scripts that repeat tasks automatically so you don't have to run them manually.

- Concepts to master: for loops (iterating over lists or files), while loops (running until a condition changes), and nested loops.
- Project to build: Bulk File Renamer. Write a script that loops through a folder of images or documents and adds a sequential number or prefix (like backup\_) to all of them at once.

# 6-functions

Organize your code into reusable blocks to keep your scripts clean as they grow.

- Concepts to master: Defining functions, passing arguments into a function, local vs. global variables, and reusing code.
- Project to build: Custom Logger. Create a reusable function called log_message that takes a string, adds a timestamp, and appends it to a centralized log file.

# 7-positional-arguments

Make your scripts dynamic by passing information directly from the terminal command line.

- Concepts to master: Using special variables like $1, $2 (arguments), $# (argument count), and $@ (all arguments).
- Project to build: Quick Backup Utility. Build a script where you type ./backup.sh /path/to/folder and it automatically targets, compresses, and saves whatever directory you threw at it.

# 8-text-processing

Learn to search, cut, and manipulate text inside files without ever opening a text editor.

- Concepts to master: grep (searching patterns), awk (column manipulation), sed (stream editing/replacing), and pipes (|).
- Project to build: Log Parser. Write a script that scans a system or server log, isolates only lines containing the word "ERROR", and extracts the specific timestamp and error code columns into a clean report.

# 9-automation-crontab

Put your scripts on autopilot so they run in the background on a schedule.

- Concepts to master: Exit codes (exit 0 vs exit 1), standard output/error redirection (>/dev/null 2>&1), and editing the system cron table (crontab -e).
- Project to build: System Monitor. Create a script that checks your disk space. If it's over 80%, it triggers a warning. Schedule this script via crontab to run automatically every day at midnight.

Which folder are you ready to create next, or would you like a starter template script to kick off the 5-loops folder?
