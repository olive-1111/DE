# Git Tutorial - Complete Hands-On Practice and Notes

1. About This Repository
This repository contains terminal session logs, practice files, and study notes from following a more complete Git Tutorial. It started with an initial one-hour section and expanded to cover the full course. As a newcomer to version control and command-line tooling, this README records what I practiced, output differences, troubleshooting notes (such as staging vs. unstaged diffs and line-ending warnings), and environment observations from working in Windows (UCRT64 / Git Bash) alongside Linux/WSL2 setups.

2. Tutorial Topics Covered

  * Setup, Snapshots & Basic Workflow
- Configuring Git (`user.name`, `user.email`)
- Initializing a Repository (`git init`)
- Git Workflow (Working Tree, Staging Area, Repository)
- Staging Files (`git add`)
- Committing Change (`git commit -m`)
- Committing Best Practices
- Skipping the Staging Area (`git commit -am`)
- Removing Files (`git rm`)
- Renaming or Moving Files (`git mv`)
- Ignoring Files (`.gitignore`)

  * Status, Diffs & Undoing Changes
- Short Status (`git status -s`)
- Viewing the Staged and Unstaged Changes (`git diff` vs. `git diff --staged`)
- Visual Diff Tool (`git difftool`)
- Viewing the History (`git log`)
- Viewing a Commit (`git show`)
- Unstaging Files (`git restore --staged`)
- Discarding Local Changes (`git restore`)
- Restoring a File to an Earlier Version

* GUI Tools & Repository Management
- Creating Snapshots Using VSCode
- Creating Snapshots Using GitKraken
- Adding The Repository
- Tracking the history using VS Code

* History, Inspection & Debugging
- Viewing The History
- Filtering The History
- Formatting The Log Output
- Creating Aliases
- Viewing a Commit
- Viewing The Changes Across Commits
- Checking Out A Commit
- Finding Bugs Using Bisect (`git bisect`)
- Finding Contributors Using Shortlog (`git shortlog`)
- Viewing the history of a file
- Restoring a deleted file
- Blaming (`git blame`)
- Tagging (`git tag`)

* Branching, Stashing, Merging & Rebasing
- Working with branches
- Comparing branches
- Stashing (`git stash`)
- Fast-forward merges
- 3-way merges
- Viewing the merged branches
- Merge conflicts
- Visual merge tools (`git mergetool`)
- Aborting a merge (`git merge --abort`)
- Undoing a faulty merge
- Squash merging
- Rebasing (`git rebase`)
- Cherry picking (`git cherry-pick`)
- Picking files from another branch

3. Beginner Hurdles and Troubleshooting Notes

Learning Git from a short intro all the way to branching, rebasing, and bisecting came with real differences and learning curves:

- Different Output Despite Similar Commands (`git status -s` and `git diff`): My files, edit order, and staging state did not always match the instructor's exact state during a lesson, so Git reported different status flags (` M`, `M `, `A `, and `MM`) and diffed whichever file actually had unstaged changes (such as `.gitignore` in my log vs. `file1.js` in the tutorial). Line changes like removing an old line and adding an updated line (such as changing `hello` to `hello world`) only appear when that exact edit exists in the file being compared, and staging a file first then editing it again produces `MM` in short status. Line-ending (`LF` vs. `CRLF`) warnings also appear when Windows `CRLF` line endings meet Linux or Git expectations, triggering `warning: in the working copy of '...': LF will be replaced by CRLF...`.
- Expanding From Basics to Deeper Git Concepts: The first hour focused on basic commits, diffs, and restoring files. Moving into the full tutorial added denser workflows like `git bisect`, `git rebase`, cherry-picking, stashing, merge conflicts, and GUI tools (VS Code and GitKraken) that took extra practice to keep straight.
- Many New Commands and a New Shell Environment: Learning Git commands alongside a shell prompt (`Acer_Nitro@ORIFU UCRT64 ~/Moon (master)`) and repository states adds cognitive load; forgetting exact syntax right after a first pass is normal while building recognition before recall.
- Skipped Steps in Tutorials: Instructors often edit files off-camera, already have prior commits or branches in their demo repo, or skip setup steps. Catching up independently using AI and docs to fill those gaps is part of real-world troubleshooting.
- Different Terminal Appearance and Repeating Sessions: Prompt formats, colors, and OS differences (Windows UCRT64 vs. WSL2 / Linux) make output look unfamiliar, so re-running a session or practicing branches and merges repeatedly helps confirm exact behavior.

4. Key Takeaways

- Patience: Moving from basic commits and diffs to branching, rebasing, stashing, and bisecting takes repetition before every workflow feels second nature.
- Meticulousness: Small details like staging states, line endings, branch names, flags, and conflict markers shape what Git does, so checking status and diffs carefully matters.
- Persistence: Hitting unfamiliar outputs, merge conflicts, or skipped tutorial steps is normal when learning Git; sticking with the problem, testing commands, and diagnosing the cause makes finishing possible.

5. How to View
Each `.md` or log file in this repository corresponds to a specific session or tutorial section containing terminal transcripts, commands tested, and notes on what differed and how it was resolved.