# Linux Crash Course for Beginners

A personal study log and reference from following along with a Linux Crash Course for Beginners tutorial on YouTube. This repository documents the intermediate Linux administration and text-processing skills I practiced, along with the command mismatches and setup gaps I worked through along the way.

# Topics Covered

1. Links & File Permissions
- Create and Manage Hard Links — Creating hard links pointing to underlying inodes and understanding how link counts and file deletion behave.
- Create and Manage Soft Link — Creating and managing symbolic links (`ln -s`) and recognizing broken or relative link targets.
- List, Set and Change File Permissions — Inspecting permission bits and changing ownership and read/write/execute access on files and directories.

2. Text Search & Regular Expressions
- Search Files with Grep — Searching files and command output for matching lines, patterns, and flags.
- Analyze Text with Regular Expressions — Matching text patterns using standard regular expressions.
- Extended Regular Expressions — Using extended regex syntax for more expressive pattern matching and grouping.

3. Users, Privileges & System Limits
- Manage Local User Accounts — Creating, inspecting, and managing local user accounts on the system.
- Configure User Resource Limits — Viewing and configuring limits on user resource usage.
- Manage User Privileges — Granting and controlling elevated privileges for users.
- Manage Access to the Root Account — Controlling and securing access to the root account.

# Obstacles Faced & What I Learned

Moving from basic navigation into permissions, regular expressions, user management, and root access meant encountering denser commands and system behaviors that felt unfamiliar at first:

- Adjusting Commands & Fixing Warnings/Errors: Some commands returned different outputs, flags, or warning messages than shown in the video. When an error or warning appeared, I used AI to figure out why the behavior differed and adjust the command cleanly.
- Handling Skipped Steps & Pre-Prepared Files: Certain parts of the tutorial assumed prior setup or used pre-prepared files that were not already in my environment. I used AI to trace the root cause, set up the missing pieces, and continue without getting stuck.
- Navigating Deeper & Unfamiliar Concepts: Topics like regular expressions, hard vs. soft links, resource limits, user privileges, and root access introduced new mental models that took careful reading and repetition to grasp as a beginner.

# Key Takeaways

- Patience: Working through unfamiliar commands, user accounts, privileges, and regex patterns takes time and repetition before the syntax and system behavior start feeling natural.
- Meticulousness: Small details like exact flags, file paths, link targets, permission modes, and regex characters make a big difference in Linux, so reading output carefully and checking each step matters.
- Persistence: Running into errors, warnings, or missing setup files is normal when learning; sticking with the problem, diagnosing the root cause, and adjusting commands makes it possible to finish.