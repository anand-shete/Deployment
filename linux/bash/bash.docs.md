# Bash

Bourne Again SHell is a command-line interface (CLI) shell program and language interpreter used to interact with a computer's operating system.

# Resources

[freecodecamp blog](https://www.freecodecamp.org/news/bash-scripting-tutorial-linux-shell-script-and-command-line-for-beginners)
[Documentation](https://tldp.org/LDP/Bash-Beginners-Guide/html/Bash-Beginners-Guide.html)

# Terminal

A terminal is GUI window where user types commands (executed by underlying shell)

# Shell

A shell is a specialized program that acts as the outer layer or interface between a user and a operating system kernel.

> Shell takes the text commands from termial, translates them into a language the operating system understands, and executes them

# Types of shell

1. **Command-Line Interface (CLI) Shells**: Text-based environments where user type commands to get things done. Example:

- Bash
- Zsh (default on macOS)
- Windows PowerShell
- Windows Command Prompt (cmd).

2. **Graphical User Interface (GUI) Shells**: Visual environments where user click icons, menus, and windows. Example:

- Windows Shell (manages desktop, taskbar, and Start Menu)
- GNOME desktop environment
- KDE Plasma
- Xfce

> A CLI shell continuously operates in a loop known as REPL (Read, Evaluate, Print, Loop)

# Bash Modes

1. **Interactive Mode**: User opens a terminal window, type a command (`mkdir demo`), press Enter, and Bash interprets and executes it immediately.
2. **Scripting Mode**: User writes a list of commands in a plain text file (usually ends in `.sh`) called a Bash script. Bash reads this file line by line to automate complex or repetitive tasks automatically

# Kernel

A kernel is the core program of a computer operating system that acts as a direct bridge between software applications and physical hardware.

# Shebang

Shebang is a combination of bash (`#`) and bang (`!`)
It tells the operating system which interpreter to load. Example

- Bash scripts can start with `#!/usr/bin/bash`
- Python scripts can start with `#!/usr/bin/python3` or `#!/usr/bin/env python3`
- Node scripts can start with `#!/usr/bin/env node`
- Zsh script can start with `#!/bin/zsh`

Whatever absolute path you put after `#!` determines the kind of script the file becomes.

> If the file does not contain shebang the operating system defaults to running it with your current terminal's active shell

> `.sh` extension is just a formality, even files with no extension can be executed with proper permissions

# `/dev/null`

`/dev/null` is a special file in Unix-like operating systems that instantly discards any data written to it. In technical jargon, it is often called the "bit bucket" or **black hole** because once data goes in, it can never be retrieved
