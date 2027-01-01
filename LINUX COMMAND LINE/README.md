# Linux Command Line for Beginners

A personal study log and command reference from following along with a Linux Command Line for Beginners tutorial (using Ubuntu / Linux terminal). This repository tracks the core Linux command-line skills I practiced, the environment differences I ran into, and how I debugged issues while learning terminal workflows for the first time.

# Topics Covered

1. Navigation, Inspection & File Operations
- Intro to the Shell : Understanding the shell interface and running commands interactively.
- Navigating the File System : Moving around directories and checking paths using `pwd`, `ls`, and `cd`.
- Exploring the System : Inspecting file types, paging through output, and working with symbolic links using `file`, `less`, and symlinks.
- Manipulating Files & Directories : Creating, copying, moving, removing, and linking files/folders with `cp`, `mv`, `mkdir`, `rm`, and `ln`.
- Practice: Manipulating Files & Directories : Hands-on drills combining file and directory management commands.

2. Commands, Text Streams & Shell Behavior
- Working with Commands : Checking how commands are interpreted, locating executables, reading manuals, and creating shortcuts with `type`, `which`, `man`, `whatis`, and `alias`.
- Redirection : Routing standard input/output streams to and from files.
- Pipelines : Chaining commands together using `cat`, `sort`, `uniq`, `grep`, `head`, `tail`, and `tee`.
- Expansions : Understanding how the shell expands expressions and prints output with `echo`.
- Quoting : Controlling how spaces, variables, and special characters are evaluated.

3. Permissions, Processes, Environment & Networking
- Permissions & Superuser : Managing file ownership/access permissions and running administrative commands safely.
- Processes & Signals : Inspecting running processes, controlling background/foreground jobs, and sending signals.
- Environment Variables : Viewing and customizing shell environment settings and `PATH` using `printenv`, `set`, and `PATH`.
- Editors & Package Management : Basic text editing in `vim` and managing software packages.
- Networking & Remote Access : Checking connectivity and network paths with `ping`, `traceroute`, `ip`, and `netstat`, plus connecting securely over `SSH`.
- Searching, Compression & Archiving : Finding files and directories (including dedicated search practice), compressing/decompressing with `gzip`, `gunzip`, and `zip`, and bundling files with `tar`.

# Obstacles Faced & What I Learned

Coming into the Linux terminal for the first time meant a steep learning curve lots of unfamiliar commands, strict syntax, and outputs that didn't always match the screen right away. A few key challenges shaped how I approached the course:

- Updating Ubuntu Before Following Along: Before jumping into exercises, I had to update packages and prepare the Ubuntu terminal environment first so commands and tools behaved properly.
- Using `student@ORIFU` Instead of the Tutorial's Username: The instructor used their own VirtualBox user account, whereas I worked as `student` on my own laptop (`student@ORIFU`). Paying attention to prompt context and user identity helped me avoid confusing path/permission mistakes early on.
- Adjusting Commands & Fixing Warnings/Errors: Not every command produced the exact same output or warning message as the video. When errors or warnings popped up, I used AI as a debugging partner to understand why the command differed and how to adjust it cleanly.
- Handling Skipped Steps & Pre-Prepared Files: Some tutorial sections moved past setup steps or used pre-existing files that weren't in my directory yet. Instead of getting stuck, I used AI to trace the root cause, recreate missing setup steps, and get back on track.


# Key Takeaways

- Patience: Terminal workflows take repetition before commands like `grep`, `chmod`, pipelines, and path navigation feel natural.
- Meticulousness: A single typo, space, flag, or wrong directory can change a command's result or throw an error reading outputs carefully matters.
- Persistence: Treating errors and mismatches as clues to investigate rather than roadblocks made it possible to finish unfamiliar topics from start to finish.