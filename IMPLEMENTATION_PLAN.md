# PlaygroundLens — Implementation Plan

## 1. Goal

**Problem Statement:**
Damaged playground equipment can injure children. Equipment checklist, damage photo, repair request, inspection history.

**Outcome:**
Opening **PlaygroundLens** presents an offline-first playground safety workspace where an inspector can complete structured equipment checklists, attach and preview damage photos, submit and track repair requests by severity/status, and review searchable inspection history with full Material 3 light and dark theme support.

- **App Name:** `playgroundlens`
- **Package ID:** `com.example.playgroundlens`
- **Platforms:** Android & Web (`flutter create . --project-name playgroundlens --org com.example --platforms=android,web`)
- **Working Folder:** `Source-Code/` (within `test application/`)

---

## 2. Screens & Navigation

### Bottom Navigation (`NavigationBar` — 4 destinations)
1. **Overview** (`DashboardScreen`) — Safety summary KPIs, equipment health breakdown, urgent repair alerts, and quick actions.
2. **Inspect** (`ChecklistScreen`) — Site/equipment selector with structured Pass / Caution / Fail checklist, notes, and damage photo attachment.
3. **Repairs** (`RepairsScreen`) — Filterable repair request queue (status & severity chips) with quick status transitions and new-request action.
4. **History** (`HistoryScreen`) — Chronological inspection log with search and site/rating filters opening detailed inspection records.

### Secondary / Modal Screens
- **Inspection Detail** (`InspectionDetailScreen`) — Full checklist breakdown, damage photo strip, linked repair requests, and copyable text summary.
- **Repair Form** (`RepairFormScreen`) — Create or edit a repair request linked to equipment or a failed checklist item, including damage photos.
- **Damage Photo Viewer** (`DamagePhotoViewerScreen`) — Full-screen photo preview with caption, timestamp, and equipment metadata.
- **Settings** (`SettingsScreen`) — Theme mode selector (Light / Dark / System), site/equipment overview, reset demo data, and app info.

No login screen is required because the problem statement specifies a single-device offline-first inspection tool.

---

## 3. Data Model & Offline-First Persistence

### Core Models (`lib/models/`)
- `enums.dart`: `EquipmentCategory`, `ChecklistStatus` (`pass`, `caution`, `fail`, `na`), `RepairSeverity` (`low`, `medium`, `high`, `critical`), `RepairStatus` (`open`, `inProgress`, `resolved`), `InspectionRating` (`safe`, `needsAttention`, `unsafe`).
- `PlaygroundSite`: `id`, `name`, `location`, `surfaceType`, `lastInspectedAt`.
- `EquipmentItem`: `id`, `siteId`, `name`, `category`, `notes`, `lastCondition`.
- `ChecklistEntry`: `id`, `equipmentId`, `equipmentName`, `prompt`, `isCritical`, `status`, `note`, `photoIds`.
- `DamagePhoto`: `id`, `caption`, `dataBase64`, `capturedAt`, `equipmentId?`, `sourceLabel`.
- `InspectionRecord`: `id`, `siteId`, `siteName`, `inspectorName`, `completedAt`, `overallRating`, `entries`, `photos`, `summaryNote`.
- `RepairRequest`: `id`, `siteId`, `siteName`, `equipmentId`, `equipmentName`, `inspectionId?`, `title`, `description`, `severity`, `status`, `photoIds`, `createdAt`, `updatedAt`, `assignedTo?`.

### Persistence Strategy
- **`shared_preferences`** storing versioned JSON payloads (`playgroundlens_state_v1`) via `LocalStorageService` and `PlaygroundRepository`.
  - Works identically on both Android and Chrome Web without native database setup issues.
  - Pre-seeds realistic sample playground data on first launch (2 sites, 8 equipment items, 2 past inspections, 3 repair requests) so every screen is immediately useful.
  - Resizes/compresses attached images via `image_picker` (`maxWidth: 800`, `imageQuality: 70`) and stores them as base64 data inside `DamagePhoto` so photos survive restarts on both Android and Web (with graceful fallback & quota warning).
- **State Management:** Lightweight `AppController extends ChangeNotifier` provided through `AppScope extends InheritedNotifier<AppController>`. Zero heavy third-party state dependencies and easy widget/unit testing.

---

## 4. Theme & `lib/` File Structure

### Material 3 Theme
- `useMaterial3: true` for both **Light** and **Dark** themes.
- Brand seed color: **Safety Teal (`#0F766E`)**.
- Semantic safety extension (`SafetyColors` `ThemeExtension`):
  - **Pass / Safe:** Emerald (`#15803D` light / `#4ADE80` dark)
  - **Caution / Attention:** Amber (`#B45309` light / `#FBBF24` dark)
  - **Fail / Critical / Unsafe:** Crimson (`#B91C1C` light / `#F87171` dark)
  - **In Progress / Info:** Slate Blue (`#1D4ED8` light / `#60A5FA` dark)
- Typography: Clean Material 3 hierarchy with high-contrast labels and minimum 48×48 touch targets for outdoor field use.

### Planned `lib/` Structure
```text
Source-Code/lib/
├── main.dart
├── app.dart
├── core/
│   ├── theme/
│   │   ├── app_theme.dart
│   │   └── safety_colors.dart
│   └── utils/
│       ├── date_formatter.dart
│       └── id_generator.dart
├── models/
│   ├── enums.dart
│   ├── playground_site.dart
│   ├── equipment_item.dart
│   ├── checklist_entry.dart
│   ├── damage_photo.dart
│   ├── inspection_record.dart
│   └── repair_request.dart
├── data/
│   ├── seed_data.dart
│   ├── local_storage_service.dart
│   └── playground_repository.dart
├── state/
│   ├── app_controller.dart
│   └── app_scope.dart
├── widgets/
│   ├── kpi_card.dart
│   ├── status_badge.dart
│   ├── photo_thumbnail_strip.dart
│   ├── empty_state_view.dart
│   └── section_header.dart
└── screens/
    ├── home_shell.dart
    ├── dashboard/
    │   └── dashboard_screen.dart
    ├── checklist/
    │   └── checklist_screen.dart
    ├── repairs/
    │   ├── repairs_screen.dart
    │   └── repair_form_screen.dart
    ├── history/
    │   ├── history_screen.dart
    │   └── inspection_detail_screen.dart
    ├── media/
    │   └── damage_photo_viewer_screen.dart
    └── settings/
        └── settings_screen.dart
```

---

## 5. Milestones & Screenshots

| Milestone | Scope / Deliverable | Screenshot | Verification |
| :--- | :--- | :--- | :--- |
| **M1** | Material 3 light/dark theme, `AppScope` + `AppController`, 4-tab `NavigationBar` shell, Overview `DashboardScreen` with KPIs, urgent alerts & quick actions | `assets/screenshots/01-dashboard.png` | `flutter analyze` + `flutter test` |
| **M2** | JSON offline persistence (`shared_preferences`), `PlaygroundRepository` CRUD, seed data, and structured equipment `ChecklistScreen` (Pass/Caution/Fail + notes + save inspection) | `assets/screenshots/02-checklist.png` | `flutter analyze` + unit & widget tests |
| **M3** | Damage photo attachment workflow (`image_picker` camera/gallery/web file picker + compressed base64 storage + sample photo fallback), `PhotoThumbnailStrip`, and `DamagePhotoViewerScreen` | `assets/screenshots/03-damage-photo.png` | `flutter analyze` + widget tests |
| **M4** | `RepairsScreen` with status/severity filter chips, status transitions (`Open` -> `In Progress` -> `Resolved`), and `RepairFormScreen` (auto-link failed checklist items) | `assets/screenshots/04-repairs.png` | `flutter analyze` + controller & widget tests |
| **M5** | `HistoryScreen` with search + site/rating filters and `InspectionDetailScreen` showing checklist breakdown, damage photos, linked repairs & copyable text summary | `assets/screenshots/05-history-detail.png` | `flutter analyze` + widget tests |
| **M6** | `SettingsScreen` (Light/Dark/System theme toggle, site list, reset demo data), dark-mode visual polish, empty states, and comprehensive regression tests | `assets/screenshots/06-dark-mode-settings.png` | `flutter analyze` + full `flutter test` suite |

### Planned Commit Pacing (Target: >= 20 real commits via 2-commit changelog workflow)
- **Step 2:** `IMPLEMENTATION_PLAN.md` (+ changelog) = 2 commits
- **Step 3:** Flutter project init + `lib/` skeleton (+ changelog) = 2 commits
- **M1:** Theme/models/state & Dashboard shell (split into 2 checkpoints) = 4 commits
- **M2:** Persistence layer & Equipment Checklist screen (2 checkpoints) = 4 commits
- **M3:** Damage photo capture/storage & full-screen viewer = 2 commits
- **M4:** Repair request form & Repairs queue screen (2 checkpoints) = 4 commits
- **M5:** Inspection history & detail breakdown = 2 commits
- **M6:** Settings, dark theme polish & full tests = 2 commits
- **Total:** **22 meaningful commits** (11 checkpoints × 2 commits, zero empty/no-op commits).

---

## 6. Verification Strategy

At every milestone:
1. Run `flutter analyze` in `Source-Code/` — must report **0 errors** (and aim for 0 warnings/infos).
2. Run `flutter test` in `Source-Code/` — all unit and widget tests must pass.
3. Run the app on Chrome (`flutter run -d chrome --web-port=8080`) and capture the milestone screenshot to `assets/screenshots/NN-short-name.png`.
4. Commit through `commit-progression-changelog-builder` (primary commit + `docs(changelog): record progression for <hash>` referencing the screenshot).

---

## 7. Risks & Open Questions

1. **Git repo & `origin` remote:** The template lives inside `test application/`, whose `origin` currently points to `https://github.com/SOCS-Elite-WR-2027/Common-Template.git`. Confirm whether commits/pushes should stay on that remote or be repointed to your own repository URL before Step 3's first push.
2. **Outer vs. nested `.git`:** The outer folder `moblie-application/` has an uninitialized `.git` repo; all template work, commits, and pushes belong inside `test application/`.
3. **Browser storage limits for photos:** Chrome `localStorage` (`shared_preferences`) is typically capped around 5 MB. Images will be resized (`maxWidth: 800`, `imageQuality: 70`) and we will display a clear warning if saving fails due to storage quota.
4. **Keylogger status:** `setup\keylogger\Windows\check.ps1` has not been run yet (scheduled in Step 5 unless you want it checked/started earlier).
5. **OpenCode auth & Flutter sandbox:** `%USERPROFILE%\.local\share\opencode\auth.json` is absent, so commits will follow `SKILL.md` directly via `update_changelog.py`. On this Windows machine, `flutter` commands require running outside the default sandbox.
