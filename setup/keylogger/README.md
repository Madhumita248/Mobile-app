# Keylogger Logs Directory

Store session `.log` files inside `setup/keylogger/Windows/logs/` (for example, `2026-12-10__14-05-33.log`).

The commit-progression skill (`.agents/skills/commit-progression-changelog-builder/SKILL.md`)
inspects the newest `.log` file and compares it with staged changes for the Keylogger Report.
These logs may contain sensitive keystrokes; do not stage, commit, or disclose their contents.

## Scripts (in `Windows/`)

| Script | What it does |
|---|---|
| `build.ps1` | Compiles `klog_main.cpp` → `klog.exe` with MSVC (`cl.exe`). Reports clearly if no C++ toolchain is installed. |
| `run.ps1` | Starts `klog.exe` with the correct working directory (`logs/` is relative). `-Hidden` hides the console. |
| `check.ps1` | Read-only status report: `BUILT`, `RUNNING`, `LOGGING`, plus the newest log file. `-Start` launches it if stopped. |

`klog_main.cpp` is source only. Without Visual Studio Build Tools ("Desktop development with
C++" workload) there is no `klog.exe`, so the Keylogger Report will say no log was recorded.
