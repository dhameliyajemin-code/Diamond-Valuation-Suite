# Git and GitHub Workflow Guide

This document explains the workflow for maintaining this project on GitHub and how to use the helper script.

## Git Workflow Concepts

Git uses a three-stage system to track and save changes:

1. **Working Directory**: The actual files you are modifying on your computer.
2. **Staging Area (Index)**: A prep area where you choose which changes will be included in the next commit.
3. **Local Repository**: The saved history of your project on your local machine (commits).
4. **Remote Repository**: The copy of your repository hosted on GitHub.

```mermaid
graph LR
    A[Working Directory] -->|git add| B(Staging Area)
    B -->|git commit| C(Local Repo)
    C -->|git push| D(GitHub Remote)
    D -->|git pull| A
```

---

## Using the `gitpush.bat` Helper Script

To make pushing updates to GitHub easier, we have created a script: `git-helper/gitpush.bat`.

### How to use it:
1. **Modify your files**: Work on your code as usual (e.g., editing `index.html`).
2. **Double-click `gitpush.bat`**:
   - The script will open a Command Prompt window.
   - It will show a summary of all modified/new files.
   - It will stage all changes automatically.
   - It will prompt you to enter a **commit message** (describing what changes you made). If you just press Enter, it defaults to `"quick update"`.
   - It will commit the changes locally.
   - It will push the commit to your GitHub repository.
3. **Press any key to close** the window once finished.

---

## CLI Troubleshooting

If the script fails, check for these common issues:
- **Authentication**: Ensure you are logged into GitHub CLI (`gh auth status`).
- **Merge Conflicts**: If you made changes directly on GitHub (e.g., editing files on the web interface), you must run `git pull` locally first to sync the changes before you can push new commits.
