# Starting the shell

The **shell is a program**, which operating system launches it upon finding the executable.
The system uses the `PATH` environment variable to locate the corresponding executable file.
The file `/etc/shells` gives an overview of all valid login shells on a Linux system.
To find out your current shell, use `echo $SHELL` command

To start a Unix shell, enter its name in the terminal:

- `sh` to start bourne SHell
- `bash` to start Bourne Again SHell
- `zsh` to start z shell

# Command Syntax

Linux commands follow this syntax

```sh
command [options] [arguments]
```

**command**: is the name of the command user want to execute
**[options]**: Options or flags, often preceded by a hyphen `-` or double hyphen `--` modify the behavior of the command.
**[arguments]**: Arguments are the inputs for the commands (optional).

# Bash Utility

| Command      | Description                                            |
| ------------ | ------------------------------------------------------ |
| `ps`         | check the type of shell user have                      |
| `which bash` | check your bash shell path                             |
| `date`       | displays the current date                              |
| `pwd`        | displays the current working directory                 |
| `echo`       | prints a string or value of a variable in the terminal |
| `echo $-`    | check all the current options that are set             |
