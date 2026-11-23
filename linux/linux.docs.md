## References
[Official Ubuntu Documentation](https://help.ubuntu.com)
[Process lifecycle](https://www.freecodecamp.org/news/learn-linux-for-beginners-book-basic-to-advanced/#heading-84-managing-linux-processes-via-command-line)


## Linux command usage
|Command | Description|
|-----|-------|
| man <command>	     |       Opens the manual page — detailed explanation, syntax, flags, examples.|
| info <command>	     |       More in-depth than man, sometimes interactive. Shows extended documentation.|
| whatis <command>	     |   Gives a one-line description of what a command does.|
| apropos <keyword>	     |   Searches all manual pages for matching keywords. Useful if the exact command is unknown.|
| <command> --help	|        Quick reference for command usage & options.|

> number inside the bracket in Linux manual pages, like deluser(8), represents the section of the manual (man) pages where the command or topic is documented. Refer to: https://unix.stackexchange.com/questions/610339/what-is-sections-in-man-pages-in-linux   



## GNU Project
GNU stands for GNU's Not Unix. Founded by Richard Stallman in 1983, the goal of the GNU Project was to build a free Unix-like operating system. The GNU Project re-implemented all the core components of Unix, except the kernel like shell (`bash`), Core utilities (cp, mv, ls, etc.) → from GNU Coreutils, Compiler (GCC), Debugger (GDB), Make, Autoconf, C Library (glibc)
All these were free software replacements for proprietary Unix tools. Stallman and the GNU Project tried to build a kernel called GNU Hurd. It failed—complex architecture, slow development. But in 1991, a Finnish student named Linus Torvalds released a Unix-like kernel called Linux. It was fast, simple, monolithic, and it worked.


// Why do people say "GNU/Linux"?
Because the kernel is just one part of an OS. What most people call “Linux” is actually the Linux kernel (from Linus) and the GNU userspace tools (from Stallman & GNU). Without GNU software, Linux is useless to most users. No ls, bash, cp, grep, make, gcc, etc.


// History of Linux
    Linux       – just the kernel (core part of the OS which manages hardware, processes, memory).
    GNU/Linux   – Kernel + system tools/utilities like gcc, bash, ls, cp, mv,etc. but we often just say Linux. It's a Unix-like OS, but not Unix because it wasn’t derived from the original AT&T codebase.
    POSIX       – Set of standards for UNIX-based systems.
Unix was the OG, POSIX was the rulebook, Linux was the clone that changed the world. Different groups packaged the Linux kernel with software and tools:  Debian, Red Hat, Slackware – early ones. Now we have Ubuntu, Arch, Fedora, Alpine, etc.



// What is open source ?
Whenever source code is created, it is automatically considered copyrighted, and its distribution is governed by the copyright holder through software licenses. Open source software is software whose source code is freely accessible, allowing anyone to utilize, modify, and distribute it.


// POSIX
POSIX stands for Portable Operating System Interface (for Unix). It is a set of IEEE standards (originally IEEE 1003) published starting in the late 1980s, formalized by the IEEE and later The Open Group. Modern operating systems that conform to POSIX are macOS (certified), Linux (mostly compliant, though not formally certified), FreeBSD, OpenBSD, etc., QNX, AIX, etc. Also, tools like Docker, POSIX Makefiles, CI/CD, compilers, build systems—all depend on a predictable POSIX environment.


// Wayland
Wayland is a modern system that controls how windows, apps, and graphics appear on your screen. It’s like the invisible manager that decides where your browser window sits, how it moves, and how your touchpad gestures (like pinch-to-zoom) work. Ubuntu uses Wayland by default in newer versions (like 22.04 or 24.04) because it’s smoother, more secure, and better for gestures like zooming with a touchpad.
Run echo $XDG_SESSION_TYPE in a terminal. If it says wayland, you’re using Wayland.


// X11 (X Window System)
X11 is the older system that Wayland is replacing. Like Wayland, it manages windows and graphics but is less modern and clunkier with things like touchpad gestures. Some Ubuntu setups (or older apps) still use X11 because not everything works perfectly on Wayland yet. For example, some developer tools might need X11.
Run echo $XDG_SESSION_TYPE. If it says x11, you’re on X11. You can switch between Wayland and X11 at the login screen by clicking the gear icon and choosing a session.


// GNOME
In simple terms — GNOME is the graphical layer that sits on top of the Linux operating system, giving us things like: A desktop ,Panels and menus, Windows and icons, Graphical settings tools, A file manager (called Nautilus). Other desktop environments exist (like KDE, XFCE,Cinnamon, etc.), but Ubuntu sticks with GNOME for its simplicity but we can switch it anytime if we want. GNOME has apps like “Files” or “Settings”


// GRUB
GRUB is the bootloader, a tiny program that starts your computer and loads Ubuntu (or other operating systems if you have them). It’s the screen you see briefly when you turn on your PC, letting you pick which system to boot. If you dual-boot (e.g., Ubuntu and Windows), GRUB is what lets you choose. You can also tweak it to fix boot issues or change settings.


// Terminal
A text-based window where you type commands to install stuff, run code, or fix things. Ubuntu generarlly uses the  “GNOME Terminal”. We can install other terminals like Tilix, Kitty, Alacritty.


// Shell 
Shell is the language you use in the terminal to talk to Linux. Ubuntu uses `bash` shell by default. The language interpreter that runs inside the terminal — processes commands, scripts, variables. Eg. Bash, Zsh, Fish, Sh, Ksh.
The magenta or purple-ish terminal window is the GNOME Terminal (that’s the visual app part — the terminal emulator). Inside that, the default shell is almost always Bash unless changed.


// Window Manager
A part of the desktop environment that controls how windows behave (e.g., resizing, moving, or minimizing them). GNOME’s window manager (called Mutter) works with Wayland to make things smooth. On X11, it’s different. Example: Dragging a window to resize it—that’s the window manager’s job. Rarely something you tweak, but good to know if you’re digging into graphics bugs.


// Kernel
It is the heart of Linux. It’s the core software that talks to your hardware (CPU, RAM, touchpad, etc.) and lets apps run. Ubuntu’s kernel gets updated to add features (like better touchpad support) or fix bugs. Example: When your touchpad works after an update, the kernel probably got a new driver. You might need to update the kernel for new hardware or check kernel logs (dmesg) for hardware issues (e.g., touchpad not zooming)


// Driver 
A “driver” is just kernel-level code that knows how to talk to a specific piece of hardware. Eg. Your Realtek Bluetooth chip doesn’t magically "speak Linux.". Linux needs a btusb kernel module, which supports many chips, including partially your Realtek 8852BU/BE. But The built-in driver (btusb) in Ubuntu is generic, and often doesn’t support every quirk of new hardware. Vendors like Realtek don't upstream full Linux support immediately. So the community maintains unofficial drivers, like lwfinger/rtl8852bu, which we can build from source. That’s what we mean by “building the driver” — we’re compiling this unofficial Linux driver from C code into a .ko module that your kernel can load.


// Linux boot process 
When you power on your computer, the BIOS (Basic Input/Output System) or UEFI (Unified Extensible Firmware Interface) performs hardware checks and then loads the bootloader, typically GRUB. GRUB then loads the Linux kernel into memory. The kernel initializes hardware drivers, mounts the root file system, and finally starts the init process, which is systemd in modern Ubuntu systems. Once the kernel loads systemd, it takes over the responsibility of bringing the rest of the system up and running. 


// Systemd
Systemd is the default init system that manages all the background services (like Wi-Fi, sound, or app startups) after Ubuntu boots. By enabling a service with systemd, it ensures that the service starts automatically when the system boots, even if you reboot your machine. It has a process ID of 1 indicating that its an ancestor of every process.


// Firewall
A Linux firewall refers to the functionality within the Linux operating system that controls incoming and outgoing network traffic based on a defined set of rules. This functionality is primarily managed by Netfilter, a framework within the Linux kernel, and various user-space tools are used to interact with it. It's generarlly considered a good practice to enable ufw after a fresh Ubuntu installation


// Domain Name Server (DNS)
You can change your DNS namserver to be something other than 127.0.0.53 as specified in /etc/resolv.conf. To change the DNS nameserver permanently, comment the one inside /etc/resolv.conf and then modify the one inside /etc/systemd/resolved.conf to make the change persistant accross reboots


// pipe 
In Operating Systems, a pipe connects two programs so the output of one becomes the input of another. It’s most commonly used in Unix/Linux terminals eg. ls | grep ".js". The | is a pipe. It sends the output of ls directly into grep.


// .deb 
A .deb file is a Debian package (used by Ubuntu, Debian, and derivatives). It contains Binary files (the actual software), Metadata (dependencies, installation scripts, etc.). Think of it like a .exe for Windows, or .pkg for macOS — but specific to Debian-based distros


// Package
It is a bundle of software (app, library, or tool) ready to install. Ubuntu uses two types: .deb (for apt) and snap packages. Packages make installing complex software easy. Example: The gcc package is the C compiler you might need for coding.


// Source vs Binary packages
Programmers write source code in a programming language. This source code is then compiled into machine code that the computer can understand. The compiled code is called binary code. When you download a package, you can either get the source code or the binary code. The source code is the human-readable code that can be compiled into binary code. The binary code is the compiled code that the computer can understand.
Source packages can be used with any type of machine if the source code is compiled properly. Binary, on the other hand, is compiled code that is specific to a particular type of machine or architecture. You can find the architecture of your machine using the uname -m command.


// Package dependencies
When you install a program, its dependencies must also be installed. Most required dependencies are usually already installed, but a few extra ones might be needed. So, don't be surprised if several other packages are installed along with your chosen package. These are the necessary dependencies.


// Repository
A repository is a collection of software packages that are available for installation via a package manager. Linux uses repositories to store software packages. A package manager also stores an index of all of the packages available from a repo. Sometimes the index is rebuilt to ensure that it is up to date and to know which packages have been upgraded or added to the channel since it last checked. On Ubuntu, you can file the list of sources in /etc/apt/sources.list.d/ubuntu.sources file.


// dpkg 
dpkg stands for Debian Package. It's the low-level package manager to install, build, remove and manage Debian packages. Just know basic commands, and always use apt.


// apt
Advanced Package Tool is used for installing packages in debian-based systems. It reads sources from /etc/apt/sources.list.d/.  By default, Ubuntu uses http://archive.ubuntu.com/ubuntu. Always install through APT first (safe, stable, native to Ubuntu). If package is not available, then try snap or the PPA. 


// Snap
Snap is a way to install apps on Ubuntu. It’s like an app store, but apps come in self-contained “snap” packages that work across many Linux distros. But snaps can be slower to start than traditional packages.  Slower startup times. Self-contained (includes dependencies), so bigger in size.


// PPA (Personal Package Archive):
It is a special repo for newer or unofficial software. We can say that its like a specialty shop for rare ingredients. You might add a PPA to get the latest Node.js or a niche tool. Its riskier — manual trust required and can break the system if misused. Should be last resort. PPAs are managed by apt, just like the default Ubuntu repositories.


// Dkms
A system that automatically updates drivers when the kernel updates. Ensures your touchpad or Wi-Fi keeps working after updates. Example: Graphics drivers often use dkms. Dkms is like an auto-repair bot for drivers. You might see dkms when installing proprietary drivers (e.g., NVIDIA).


// Mesa
Mesa is an open-source graphics library that provides a bridge between software applications and graphics hardware. It is primarily used on Linux and other Unix-like systems to implement standard graphics APIs like OpenGL and Vulkan. 


// Flatpak
Another way to install apps, like Snap, but less Ubuntu-specific. It’s another “universal” package system. Some apps (e.g., newer versions of GIMP) are available as Flatpaks instead of snaps or apt packages. Flatpak is like Snap’s cousin—similar idea, different flavor. You might use Flatpaks for niche tools thaht are not in apt or Snap


// .desktop files
They are present in /usr/share/applications and ~/.local/share/applications. Linux uses the XDG Base Directory Specification to determine which .desktop file to use when launching an app. If same files are present in both dirs, then local one gets higher priority. Use `gtk-launch ulauncher` to check.


// GIMP 
It stands for GNU Image Manipulation Program. It’s a free, open-source raster graphics editor used for tasks such as Photo retouching and editing, Image composition (combining multiple images), Graphic design, Drawing and painting. GIMP is a powerful alternative to expensive image editing software like Adobe Photoshop, and it’s great for users who need a flexible, customizable, and free tool for graphic work and photo editing.


// Libinput
Libinput is a system that handles input devices (touchpad, mouse, keyboard) in Ubuntu. Libinput makes your touchpad recognize gestures like pinch-to-zoom, especially on Wayland. Example: If zoom works in Firefox, thank Libinput (and Wayland). Libinput is like a coach teaching your touchpad how to move. Debug touchpad issues with libinput debug-events (needs libinput-tools installed)


// Driver
It is a software that lets Ubuntu talk to hardware (e.g., touchpad, Wi-Fi, graphics card). Without the right driver, your touchpad might not support zooming. Example: A Synaptics touchpad driver enables gestures on older laptops. Drivers are like translators between Ubuntu and your hardware. Check drivers with `lspci` or `lsusb`.


// Xinput
It is a tool to manage input devices (like touchpads) on X11 only. You can use it to test if your touchpad supports multitouch for zooming. Example: `xinput list` shows your touchpad. `xinput test <id>` checks gestures.Useful for scripting or debugging input problems on X11.


// WINE
WINE stands for `WINE Is Not an Emulator`. When a Windows program runs, it expects Windows system calls like: .dll (Dynamic Link Libraries), Windows file system structure, Registry, drivers, APIs, Linux doesn’t have any of those.WINE acts like a translator — it converts those Windows system calls into something the Linux kernel can understand, on the fly, without creating a virtual machine essetially running Windows software on Linux. It’s not perfect — some programs run flawlessly, others might crash or behave oddly.


// Links
Links are just references to files or folders. There are two kinds:
1. Soft Link (aka Symbolic Link)
    It’s like a shortcut — a file that points to another file/folder by path. They act as pointers to a file's location, not the data itself, and deleting the original file breaks the link.
2. Hard Link
    Hard links create multiple entries in the file system that point to the same inode (data structure holding file information), so changes to one are reflected in all. They can’t link to directories.


// tar
tar = Tape Archive. GNU 'tar' saves many files together into a single tape or disk archive, and can restore individual files from the archive. It does not compress anything.


// gzip 
gzip = GNU Zip. Compress or uncompress FILEs (by default, compress FILES in-place). It compresses a single file to reduce size. It compresses one file only — so we usually tar first, then gzip.


// What about tar.gz?
First: tar packs many files → into one .tar file.
Second: gzip compresses that .tar → into one .tar.gz file. And that’s why .tar.gz is sometimes called a "compressed tarball"


// zip
.zip both packs + compresses at the same time. Each file inside .zip is compressed separately. It is mainly designed for Windows users originally. "deflate" is the actual compression algorithm used by zip. In Linux/Unix world, tar+gzip is considered more traditional and flexible because tar preserves Linux file permissions (rwx), symlinks, timestamps perfectly.


// curl 
curl  is  a tool for transferring data from or to a server using URLs. It supports these protocols: DICT, FILE, FTP, FTPS, GOPHER, GOPHERS, HTTP, HTTPS, IMAP, IMAPS, LDAP, LDAPS, MQTT, POP3, POP3S, RTMP, RTMPS, RTSP, SCP, SFTP,  SMB, SMBS, SMTP, SMTPS, TELNET, TFTP, WS and WSS.


// stdout
stdout stands for standard output. It is one of the standard communication channels in Unix/Linux systems. It basically means, that the data is printed directly in the terminal.


// $PATH 
$PATH is an environment variable that tells the shell where to look for executable files when a command is entered. For example, when we type node or npm, the system doesn't magically know what to run. It checks each directory listed in $PATH (in order), and the first match found is executed.



// Users
A linux user provides separation between different people and programs that can run commands. Humans identify users by a name, as names are easy to work with. But the system identifies users by a unique number called the user ID (UID). There are three main types of user accounts:
1. Superuser: The superuser has complete access to the system. The name of the superuser is root. It has a UID of 0.
2. System user: The system user has user accounts that are used to run system services. These accounts are used to run system services and are not meant for human interaction.
3. Regular user: Regular users are human users who have access to the system.
By default, users are present inside /etc/passwd file and their passwords are stored in encrypted format in the /etc/shadow. Only a specific set of users can be granted permission to run commands with sudo. This is defined in the /etc/sudoers file. You can find the sudo logs using cat /var/log/auth.log | grep sudo. Linux also flags and stores alert logs for unauthenticated access.


// Group
A group is a collection of user accounts that share access and resources. Groups have group names to identify them. The system identifies groups by a unique number called the group ID (GID). By default, the information about groups is stored in the /etc/group file. The password for the group is stored in the /etc/gshadow file for security reasons. The password is optional and appears empty if not set. The groups are further divided into 'primary' and 'supplementary' groups.
1. Each user is assigned one primary group by default. This group usually has the same name as the user and is created when the user account is made. Files and directories created by the user are typically owned by this primary group.
2. Supplementary groups are extra groups a user can belong to in addition to their primary group. Users can be members of multiple supplementary groups. These groups let a user have permissions for resources shared among those groups. They help provide access to shared resources without affecting the system’s file permissions and keeping the security intact. While a user will always belong to one primary group, belonging to supplementary groups is optional.


// Permissions 
1. Read: For regular files, read permissions allow the file to be opened and read only. Users can't modify the file. Similarly for directories, read permissions allow the listing of directory content without any modification in the directory.
2. Write: When files have write permissions, the user can modify (edit, delete) the file and save it. For folders, write permissions enable a user to modify its contents (create, delete, and rename the files inside it), and modify the contents of files that the user has write permissions to.
3. Execute: For files, execute permissions allows the user to run an executable script. For directories, the user can access them, and access details about files in the directory.


// SSH 
https://www.freecodecamp.org/news/learn-linux-for-beginners-book-basic-to-advanced/#heading-82-connecting-to-remote-servers-via-ssh
SSH stands for Secure Shell. It is a cryptographic network protocol that allows secure communication between two systems. The default port for SSH is 22. Connection to a server follows a handshake after which the client and server communicate securely with encryption


## Linux Installation directories
When we install applications (like FFmpeg) using apt, they are typically installed across multiple standard system directories — depending on the type of file
    1. Main Executables (binaries): Installed in /usr/bin/ffmpeg. We can confirm it with `which ffmpeg`
    2. Libraries (if any): These go to /usr/lib/
    3. Man Pages (manuals): /usr/share/man/
    4. Configuration files (if any): Usually placed in /etc/
    5. Documentation: May be placed in /usr/share/doc/ffmpeg/
So in general, everything is distributed in standard system locations — nothing goes into a single folder like Windows programs.