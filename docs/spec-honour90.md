# Honour-90 — spec

Source: `scan.md` in this folder (Honor 90 Performance Diagnostic Agent, verbatim copy of the uploaded file). The app turns that Claude Code / ADB prompt into a phone-side companion app.

## What the app is
A diagnostic guide + checklist for an Honor 90 (MagicOS 7.x/8.x, Android 13/14, Snapdragon 7 Gen 1 Accelerated, UFS) that lags, stutters while scrolling / switching apps, and feels slow most of the time.

## What it is NOT
- It does not run ADB, does not connect to a phone, and does not change anything on a device. No phone is connected to this build; all scan results shown are **labelled DEMO sample data**.
- It never roots, unlocks, flashes, factory-resets, or reads personal data. Those rules from scan.md §1 and §7 are shown in-app under Ground Rules.

## Screens (bottom nav: Home / Scan / Permissions / Report / Fixes)
1. **Home** — device card (Honor 90, MagicOS 8.0, Android 14, Snapdragon 7 Gen 1), overall health 5.0/10 (demo), 7 subsystem scores, symptoms, quick actions, ground-rules summary.
2. **Permissions** — P1–P9 checklist from scan.md §2, in order, tap to confirm; progress bar; "Check connection" shows the `adb devices -l` verification steps and, in demo, reports no device connected.
3. **Scan** — Phases 1–7 from scan.md §4. Each phase: purpose, exact ADB commands (mono), thresholds, demo result, status (healthy / warning / critical). "Run scan" simulates the read-only pass and marks phases done.
4. **Report** — scan.md §5–§6: verdict (3 lines), health-score table 0–10, top root causes ranked with Cause → Evidence → Impact → Fix → Reversible, fix plan summary, things that could NOT be checked, raw-data index.
5. **Fixes** — scan.md §7 numbered menu (11 fixes). Each: command, risk badge (SAFE / CAUTION), undo. Tapping "Ask to apply" shows the confirm dialog (exact command, what it does, reversible?) — in demo it records "Approved (demo)" and applies nothing to a real device.

## Tokens
Dark diagnostic theme: bg #10151A, surface #1B232C, ink #E8EEF2, muted #8A9BA8, accent teal #35C4A8, warn amber #E8A13D, critical rose #E56A5A, good green #4CAF7D. 20px side padding, 16px cards.

## Verification
`flutter analyze` 0 issues, `flutter test` green, `flutter build web` OK.
