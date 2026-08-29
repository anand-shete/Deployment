This file only contains the basic usage of most used linux command, to get detailed usage for any command, refer to the man page of specific command or get help online.


// TODO Learn to use ls, cd, cp, mv, grep, awk, sed, cat, head, tail, cut, find.
Know how pipes (|) and redirections (>, >>, <, 2>) work.


// File and Directory Commands
man hier                                    # Get detailed information about linux folder structure
pwd										    # Show the current working directory
ls      								    # List files and directories
cd      					    		    # Change directory
mkdir      				    			    # Create a directory, if it doesn't exits
rm <file>                                   # Delete a file
rm -r <dir>                                 # Delete a directory
touch <file>							    # Create an empty file
cp <source> <destination>				    # Copy a file from source to destination 
mv <source> <destination>				    # Move or Rename a file, you can also use glob patterns


// Searching files and text
find                                        # Search for specific files and directories
grep            						    # Search inside files, directories, etc. for matching regular expression
sed                                         # Stream editor for filtering and transforming text inside files
awk                                         # Text processing and manipulating language of Linux 
cut, sort, uniq,...                         # Some other important commands when dealing with logs files


// File Viewing & Editing
cat <file>								    # View contents of a file
tac <file>								    # View file contents in reverse
less <file>								    # View file with scroll support	
more <file>								    # View file page-by-page (keyboard only)	
head <file>								    # Show the first 10 lines of a file	
tail <file>								    # Show the last 10 lines of a file	
nano <file>								    # Open file in nano text editor	
vim <file>					                # Open file in vim text editor
wc <file>                                   # Prints the number of lines, words and characters of a file
diff <file1> <file2>                        # Compares file line by line
echo "Hello" 							    # prints text to the terminal
echo "Hello" > file.txt					    # Print text to terminal or file



// User Commands
who										    # Show logged-in users
whoami									    # Show current logged-in user
passwd <user>							    # Change user password
id <user>								    # Show user ID (UID), group ID (GID) and other details
su <user>								    # Switch user to another
adduser                                     # Add or manipulate user or groups
usermod                                     # Modify a user account (Add, remove user from group)
deluser                                     # Delete user and related files
getent                                      # Get entries from Name Service Switch libraries



// Permissions
groups <user>							    # Shows all groups user is in
chown <user> <file>						    # Change ownership for a <file>
chown :<group> <file>					    # Change only the group (keep the owner unchanged)
chown <user>:<group> <file>				    # Change both owner and <group> for a <file>
chown -R <user>:<group> <dir>			    # Change ownership for a <dir> and its sub directories
chmod 755 <file>						    # Change permissions (mode) for a file. (r=4, w=2, x=1) for owner, group and others



// Process Management
ps										    # Display information about all processes
kill <PID>								    # kill process using its PID (Graceful termination)
kill -9 PID								    # kill process using its PID (Forceful termination)


// Disk and Storage Commands
lsblk									    # List Block (Disks & Partitions)
blkid									    # Show UUID of a specific block
fdisk									    # Partition a disk (interactive)	
mkfs 									    # Create a file system
umount /mount/path 						    # unmount a filesystem like unmount a USB safely
mount /fs /path/to/mount				    # mounts a filesystem
df										    # Shows disk usage of all filesystems 
du										    # Check disk usage of any file/directories



// Network Commands
ifconfig								    # Use its modern successor `ip a` to show network interfaces
netstat									    # Used to display network connections, routing tables....
ss -tulnp								    # Socket Statistics. More efficient and faster than netstat	
ping google.com							    # Test connectivity to a host
traceroute google.com					    # Show route packets take to a host	
wget <url>								    # Used to retrieve files via HTTP/HTTPs or FTP
curl    								    # Used for tranferring data over various protocols
ssh                                         # Get secure access to a machine
scp file.txt user@server:/home/user/	    # Securely copy files over SSH



// System and Performance Monitoring
uname 									    # Shows system information like kernel release, architecture, etc.
lscpu                                       # Shows information about the CPU architecture
uptime									    # ***Shows system uptime and load averages
nproc 									    # Check total available cores for CPU
top										    # Shows real-time system resource usage
htop									    # Its like top, but on steriods
nice									    # Start a process with a priority
free									    # Shows detailed memory usage.
vmstat									    # Shows system performance metrics
iostat									    # Shows CPU and disk I/O stats
dmesg									    # Shows system boot logs	
history									    # Shows command history		



// Package Management (Debian-based systems)
apt list --installed					// show installed packages
sudo apt search <package> 				// Searches for a package in the repositories
dpkg -l | grep tilix					// Searches for the installed package in our system
sudo apt show <package>	  				// Shows detailed info about a package.
sudo apt update  						// Refresh the list of available packages and their versions
sudo apt upgrade						// Installs latest version of packages that have been updated 
sudo apt install <package> 				// Install a package
sudo apt install /path/to/file.deb		// Install software from a local .deb file
dpkg -i <package.deb> 					// Use only if you need low-level contol
sudo apt remove <package> 				// Remove a package
sudo apt purge <package>				// Remove package and config files


// Archiving and Compression
tar -cvf <result> <dir>					// create a tar archive from a dir and call it <result>
tar -xvf <file.tar>						// Extract a .tar archive
tar -xvf <file.tar>	-C <dir>			// Extract a .tar archive to a specific <dir>
tar -tvf <file.tar>	-C <dir>			// List files inside a tar archive before extracting
tar -czvf <result> <dir>				// Create a tar.gz archive (a tar archive compressed with gzip).
unzip -l <dir>							// See the contents before extracting a zip file
unzip <file>							// Extract a zip archive
unzip <file> -d <dir>					// Extract a zip archive to a specific <dir>
zip <result> <file>						// Create a zip archive <result> from a single or multiple <file> 
zip -r <result> <dir>					// Create a zip archive <result> from a dir. -r means recursive 



sudo passwd   		      		// set password(default username ubuntu for ec2)
sudo service nginx restart    	// restart nginx
sudo service pm2 restart    	// restart pm2
sudo apt update
sudo apt install npm
sudo apt install node  
systemctl restart ssh         	// restart ssh




// Setting up FileZilla
Edit -> Setting -> SFTP -> Add key file
Win + R -> sysdm.cpl -> System Properties -> Remote -> Allow remote connection to computer
File -> Site Manager -> Protocol -> SFTP -> Enter host,port:22, Normal login, username:ubuntu -> Connect




// Linux firewall 
sudo npm install pm2 -g
lsof -i tcp:3000
kill -9 pidNumber          	// pid from above cmd
curl localhost:3000 		// In duplicate session



// to Enable Password based Authentication 
cd etc/ssh/sshd_config PasswordAuthentication Yes
systemctl restart ssh