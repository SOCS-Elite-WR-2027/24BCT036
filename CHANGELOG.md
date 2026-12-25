# Changelog

All notable commit-by-commit progressions for this project are documented in this file (most recent first).

---

## [a9291c8] - 2026-12-25 15:58:37 IST

- **Progression**: `1e96872` --> `05ec62b` --> `a9291c8`
- **Old Commit Hash**: `1e96872` (changelog commit: `05ec62b`)
- **New Commit Hash**: `a9291c8`
- **Timestamp (IST)**: `2026-12-25 15:58:37 IST`
- **Commit Message**: `feat(m2): add structured equipment checklist screen with notes and save`

### Progression Summary
Completed Milestone 2 with the structured equipment ChecklistScreen: site and equipment selection, category-aware Pass/Caution/Fail prompts with critical badges, issue notes, linked damage photo thumbnails, live inspection rating and Save inspection wired to offline persistence. Added PhotoThumbnailStrip plus widget test; captured assets/screenshots/02-checklist.png. Resolved a OneDrive cloud-placeholder lock on generated build/ by redirecting it to a local temp junction so Flutter can run on Chrome. flutter analyze clean and flutter test passed (11 tests).

### Keylogger Report
Latest keylog setup/keylogger/Windows/logs/2026-12-25__15-00-45.log records the user message 'check the git push rejection fix the issues safely. verify all flutter test run the application in chrome', Chrome navigation to localhost and the playgroundlens - Google Chrome window, followed by 'yes'. These keystrokes correspond to verifying the push, running tests and approving the M2 checklist checkpoint.

---

## [1e96872] - 2026-12-25 15:34:47 IST

- **Progression**: `c83b363` --> `ae619a6` --> `1e96872`
- **Old Commit Hash**: `c83b363` (changelog commit: `ae619a6`)
- **New Commit Hash**: `1e96872`
- **Timestamp (IST)**: `2026-12-25 15:34:47 IST`
- **Commit Message**: `feat(m2): add versioned JSON offline persistence and repository`

### Progression Summary
Added versioned shared_preferences JSON storage with quota error reporting and a PlaygroundRepository that serializes the full offline dataset. Wired AppController.initialize() to load saved state on startup and auto-persist every mutation, with corrupt-payload fallback. Added three persistence tests; flutter analyze clean and flutter test passed (10 tests).

### Keylogger Report
Latest keylog setup/keylogger/Windows/logs/2026-12-25__15-00-45.log records the opencode chat around the M1 approval and continuing build steps in Visual Studio Code. No separate user keystrokes were captured for the repository code itself; the checkpoint was approved via the session conversation.

---

## [c83b363] - 2026-12-25 15:29:04 IST

- **Progression**: `76b0ba8` --> `36bb95c` --> `c83b363`
- **Old Commit Hash**: `76b0ba8` (changelog commit: `36bb95c`)
- **New Commit Hash**: `c83b363`
- **Timestamp (IST)**: `2026-12-25 15:29:04 IST`
- **Commit Message**: `feat(m1): add Material 3 theme, models, state shell and dashboard`

### Progression Summary
Implemented Milestone 1: Material 3 light/dark theme with SafetyColors extension, full JSON-serializable models and first-launch seed data. Added AppController/AppScope state, a 4-tab NavigationBar shell, and the Overview dashboard with KPIs, urgent repair alerts, quick actions, site health bars and recent inspections. Screenshot captured at assets/screenshots/01-dashboard.png; flutter analyze clean and flutter test passed (7 tests).

### Keylogger Report
Latest keylog setup/keylogger/Windows/logs/2026-12-25__15-00-45.log records the GitHub OAuth callback window and opencode messages about Chrome sign-in, 'back to running page', 'what happen' and 'yes'. It also shows PlaygroundLens - Google Chrome active while the dashboard was previewed and captured. These actions correspond to resolving the push and approving this M1 checkpoint.

---

## [76b0ba8] - 2026-12-25 15:12:33 IST

- **Progression**: `2aa2362` --> `4419daf` --> `76b0ba8`
- **Old Commit Hash**: `2aa2362` (changelog commit: `4419daf`)
- **New Commit Hash**: `76b0ba8`
- **Timestamp (IST)**: `2026-12-25 15:12:33 IST`
- **Commit Message**: `chore: integrate remote README into template history`

### Progression Summary
Integrated the remote Initial commit (0e37089) into local main so GitHub can accept a fast-forward push without force-pushing. Resolved the README.md add/add conflict by keeping the student repository identity and noting the Common-Template origin. Local template and PlaygroundLens commits remain intact.

### Keylogger Report
Latest keylog setup/keylogger/Windows/logs/2026-12-25__14-34-54.log records the opencode session and GitHub sign-in/browser activity for this repository. The merge resolution was performed in this local session; no new commit-specific keystrokes were observed in the log beyond the ongoing opencode workflow.

---

## [2aa2362] - 2026-12-25 15:02:01 IST

- **Progression**: `3f70638` --> `afd71b7` --> `2aa2362`
- **Old Commit Hash**: `3f70638` (changelog commit: `afd71b7`)
- **New Commit Hash**: `2aa2362`
- **Timestamp (IST)**: `2026-12-25 15:02:01 IST`
- **Commit Message**: `feat: scaffold playgroundlens Flutter project and lib skeleton`

### Progression Summary
Scaffolded the playgroundlens Flutter project in Source-Code for Android and Web with shared_preferences and image_picker dependencies. Created the full lib/ skeleton, Android/web platform config, and a compiling 4-tab NavigationBar shell with a smoke test. Verified flutter analyze (no issues) and flutter test (1 passed).

### Keylogger Report
Latest keylog setup/keylogger/Windows/logs/2026-12-25__14-34-54.log records copying the Common-Template PROMPT.md into opencode in Visual Studio Code and typing /comm. Those actions line up with starting this Flutter scaffolding checkpoint. No unrelated keystrokes were attributed to the committed files.

---

## [3f70638] - 2026-12-25 12:03:44 IST

- **Progression**: `0bc95d4` --> `3f70638`
- **Old Commit Hash**: `0bc95d4`
- **New Commit Hash**: `3f70638`
- **Timestamp (IST)**: `2026-12-25 12:03:44 IST`
- **Commit Message**: `first commit`

### Progression Summary
Added IMPLEMENTATION_PLAN.md defining the playgroundlens Flutter architecture and offline-first scope.
Outlined 4-tab NavigationBar screens, Material 3 light/dark theme tokens, and JSON local persistence.
Scheduled milestones M1-M6 with screenshot targets and verification via flutter analyze and flutter test.

### Keylogger Report
setup/keylogger/Windows/logs/2026-12-25__11-17-54.log (4,514 bytes) is active for this session.
It logs VS Code activity in moblie-application, Edge visits to SOCS-Elite-WR-2027/Common-Template, and Notepad.
Captured typing includes playgroundlens and commit prompts matching this planning checkpoint.

---

## [a2b4a70] - 2026-12-10 23:51:22 IST

- **Progression**: `a46535e` --> `57bde24` --> `a2b4a70`
- **Old Commit Hash**: `a46535e`
- **New Commit Hash**: `a2b4a70`
- **Timestamp (IST)**: `2026-12-10 23:51:22 IST`
- **Commit Message**: `chore(template): single-copy agent layout and 5-step build prompt`

### Progression Summary
Removed the duplicate root .agents/, keylogger/ and .opencode/commands copies so setup/ is the single home for the agent.
Added a root opencode.json that registers the nested skill, loads setup/AGENTS.md and defines /commit from setup/COMMIT_COMMAND.md.
Renamed the app folder SRC/ to Source-Code/ and rewrote PROMPT.md as a five-step build plan with commit checkpoints, screenshots, APK and AAB output.
Deleted the 53.63 MB apk/app-release.apk artifact and repointed setup docs, SKILL.md and update_changelog.py to setup/ paths.

### Keylogger Report
setup/keylogger/Windows/logs/2026-12-10__22-20-26.log (6.8 KB) covers this session in VS Code on application-02.
It records the OpenCode chat asking which files matter, the request to stop duplicating the agent, and the SRC to Source-Code rename.
It also shows edits to PROMPT.md, README.md and COMMIT_COMMAND.md, plus typing /commit.
A newer log, 2026-12-10__23-00-00.log, is empty, and no root keylogger/ logs exist because that folder was removed.

---

## [a46535e] - 2026-12-10 22:34:40 IST

- **Progression**: `None (Initial Commit)` --> `a46535e`
- **Old Commit Hash**: `None (Initial Commit)`
- **New Commit Hash**: `a46535e`
- **Timestamp (IST)**: `2026-12-10 22:34:40 IST`
- **Commit Message**: `first commit on the opencode`

### Progression Summary
Added the commit-progression-changelog-builder skill and the /commit slash command.
Documented the mandatory two-commit changelog workflow in AGENTS.md and PROMPT.md.
Promoted the keylogger to keylogger/ with logs/.gitkeep tracked and binaries/logs ignored.
Captured the initial project template (docs, assets, APK) in the repository's first commit.

### Keylogger Report
keylogger/Windows/logs/ contains only .gitkeep; no promoted-keylogger .log exists for this session.
The active keylogger is klog_main.exe (pid 11636) running from setup/keylogger/Windows/, writing to setup logs.
Its newest log, 2026-12-10__22-20-26.log, records the VS Code edits and git add/commit typing behind this commit.
No root-path keylog matched this commit; start the promoted keylogger/Windows copy to populate that folder.

---
