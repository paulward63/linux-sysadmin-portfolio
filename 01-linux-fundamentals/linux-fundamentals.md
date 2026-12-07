# Linux Fundamentals

## Linux System Administrator Apprenticeship

### Objective
Develop practical confidence using the Linux command line, navigating the filesystem, managing files and directories, and investigating system information.

### Training Environment
- Host operating system: Ubuntu Linux
- Shell: Bash
- Terminal-based practical exercises

### Topics Covered
1. Filesystem navigation
2. Listing files and directories
3. Creating and managing files
4. Viewing and searching text
5. Pipes and redirection
6. Command-line troubleshooting

### Practical Experience
Exercises completed during my Linux system administration training, with explanations of the commands used and lessons learned.

## 1. Filesystem Navigation

Linux uses a hierarchical filesystem structure beginning
at the root directory (/).

During my training, I practised navigating this structure
using the Bash command line.

### Absolute and Relative Paths

An absolute path begins at the filesystem root (/)
and identifies a location independently of the
current working directory.

Example:

    cd /etc

A relative path is interpreted from the current
working directory.

Example:

    cd ../etc

The .. component refers to the parent directory.

Consequently, the destination of a relative path
depends on the directory from which the command
is executed.

### Practical Example

Starting in /home:

    cd ../etc

This resolves to /etc.

Starting in /home/paul:

    cd ../etc

This attempts to access /home/etc.

Understanding this distinction is important when
writing shell scripts, administering servers and
troubleshooting filesystem paths.

### Essential Commands

| Command | Purpose |
|---------|---------|
| pwd | Display the current working directory |
| ls | List directory contents |
| ls -l | Display a detailed directory listing |
| ls -la | Include hidden files and directories |
| ls -lh | Display file sizes in human-readable units |
| cd | Change the working directory |
| cd .. | Move to the parent directory |
| cd ~ | Return to the home directory |

### Practical Application

I used these commands to navigate my Ubuntu development
environment, manage training directories and inspect
files within my Linux system administration projects.

### What I Learned

- Linux filesystem paths begin at the root directory (/).
- Absolute paths identify locations from the filesystem root.
- Relative paths identify locations from the current directory.
- Hidden filenames begin with a dot (.).
- The ls command can combine multiple options.
- The pwd command confirms my current working directory.

## 2. File and Directory Management

During my Linux administration training, I practised
creating, copying, moving and renaming files.

### Essential Commands

| Command | Purpose |
|---------|---------|
| mkdir directory | Create a directory |
| mkdir -p directory | Create parent directories as required |
| touch file.txt | Create an empty file if it does not exist |
| cp source destination | Copy a file |
| cp -i source destination | Prompt before overwriting |
| cp -n source destination | Do not overwrite an existing file |
| mv source destination | Move or rename a file |
| mv -i source destination | Prompt before overwriting |
| rm file.txt | Remove a file |

### Practical Exercise

I created a test directory containing two files:

    report.txt
    report-backup.txt

I practised copying and renaming files while
protecting existing files from accidental overwriting.

### What I Learned

- cp copies files while preserving the original.
- mv moves or renames files.
- Both commands can overwrite existing destination files.
- The -i option requests confirmation before overwriting.
- The -n option prevents overwriting existing files.
- Backing up configuration files before editing them
  is an important system administration practice.

## 3. Viewing and Searching Files

Linux administrators regularly examine configuration files,
system logs and scripts using command-line utilities.

### Viewing File Contents

| Command | Purpose |
|---------|---------|
| cat file.txt | Display the contents of a file |
| cat -n file.txt | Display contents with line numbers |
| less file.txt | View a file one screen at a time |
| head -n 10 file.txt | Display the first ten lines |
| tail -n 10 file.txt | Display the last ten lines |
| tail -f file.log | Follow new entries in a log file |

### Searching File Contents

| Command | Purpose |
|---------|---------|
| grep "error" file.log | Find lines containing error |
| grep -i "error" file.log | Search without case sensitivity |
| grep -n "error" file.log | Display matching line numbers |
| grep -E "error|warning" file.log | Match either expression |
| grep -r "error" directory/ | Search files recursively |

### Practical Application

During my Apache administration exercises, I used
cat, grep and tail to investigate Bash scripts and
monitoring logs.

I used grep with line numbers to identify duplicate
conditional statements in a monitoring script.

I also used tail to inspect the latest Apache
monitoring results without displaying the entire log.

### What I Learned

- cat is useful for displaying small files.
- less is better suited to navigating large text files.
- tail is particularly useful when investigating logs.
- grep can locate specific information within files.
- Regular expressions allow more flexible searches.
- Line numbers help identify errors in scripts.

## 4. Pipes and Redirection

Linux allows commands to be combined using pipes and
their input and output to be redirected.

### Essential Operators

| Operator | Purpose |
|----------|---------|
| > | Redirect output, overwriting the destination |
| >> | Append output to an existing file |
| < | Read standard input from a file |
| \| | Send the output of one command to another |
| 2> | Redirect standard error |
| 2>&1 | Redirect standard error to standard output |

### Practical Examples

Count matching lines in a log:

    grep "ERROR" application.log | wc -l

Save command output to a file:

    ls -l > directory-listing.txt

Append monitoring information:

    echo "Apache running" >> monitoring.log

Display the last five log entries:

    tail -n 5 monitoring.log

### Practical Application

During my Apache monitoring project, I used output
redirection to append timestamped monitoring results
to a log file.

I also used grep to locate conditional statements
and identify duplicate code during troubleshooting.

### What I Learned

- Pipes connect the output of one command to the
  input of another.
- Redirection allows command output to be saved.
- The > operator replaces existing file contents.
- The >> operator preserves existing contents.
- Standard output and standard error are separate
  streams that can be redirected independently.

## 5. Basic System Information

Linux administrators use command-line utilities
to examine operating system information, system
resources and running processes.

### Essential Commands

| Command | Purpose |
|---------|---------|
| uname -a | Display kernel and system information |
| hostnamectl | Display hostname and OS information |
| uptime | Show system uptime and load averages |
| free -h | Display memory usage |
| df -h | Display filesystem space usage |
| lsblk | List block devices |
| ps aux | Display running processes |
| top | Monitor processes and resource usage |
| whoami | Display the current username |
| id | Display user and group identifiers |

### Practical Application

During my Linux administration training,
I examined system information on my Ubuntu
host and Rocky Linux virtual machines.

I used command-line utilities to investigate
system configuration, processes and resources.

### What I Learned

- Linux provides detailed system information
  through command-line utilities.
- Memory and disk usage can be examined separately.
- Processes can be inspected without a graphical interface.
- System information is important when diagnosing
  performance and configuration problems.
