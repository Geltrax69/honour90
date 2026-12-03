# Honour-90

Flutter companion app for the Honor 90 Performance Diagnostic Agent in `scan.md` (verbatim copy in this folder, source spec in `docs/spec-honour90.md`).

Honor 90 · MagicOS 8.0 · Android 14 · Snapdragon 7 Gen 1 Accelerated · UFS.

## Screens
- **Home** — device card, overall health 5.0/10 (demo), 7 subsystem scores, symptoms, ground rules.
- **Scan** — Phases 1–7 (Device Profile, Storage, Memory, CPU & Thermal, App & Background Audit, Graphics/Jank & ANRs, Battery & Power) with the exact ADB commands, thresholds, and demo results. Read-only.
- **Permissions** — P1–P9 checklist in order, with connection check (`adb devices -l` steps).
- **Report** — verdict, health-score table, top root causes (Cause → Evidence → Impact → Fix → Reversible), things that could not be checked.
- **Fixes** — the 11-fix numbered menu from scan.md §7, each with command, risk (SAFE / CAUTION), and undo. Every fix asks for approval first.

## Demo data, honestly
No phone is connected to this build and the app runs no ADB — all scan results are labelled demo/sample data from scan.md. Approving a fix in the app records the choice and applies nothing to a real device. The app never roots, unlocks, flashes, factory-resets, or reads personal data.

## Run
```bash
flutter analyze
flutter test
flutter build web
flutter run
```
