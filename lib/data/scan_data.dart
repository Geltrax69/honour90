// Data for the Honor 90 diagnostic app, taken verbatim from scan.md.
// DEMO values are sample results only — no phone is connected to this
// build, and nothing here is a real scan of a real device.
class PermissionItem {
  const PermissionItem(this.id, this.title, this.where, this.why);
  final String id;
  final String title;
  final String where;
  final String why;
}

const List<PermissionItem> permissions = [
  PermissionItem('P1', 'Install ADB on the Mac',
      'Mac: brew install --cask android-platform-tools', 'Talk to the phone'),
  PermissionItem('P2', 'Enable Developer options',
      'Settings → About phone → tap Build number 7×, then enter the PIN',
      'Unlock debug settings'),
  PermissionItem('P3', 'Enable USB debugging',
      'Settings → System & updates → Developer options → USB debugging',
      'ADB shell access'),
  PermissionItem('P4', 'Allow ADB debugging in “Charge only” mode',
      'Developer options (Honor-specific toggle)',
      'Honor drops ADB otherwise'),
  PermissionItem('P5', 'Approve the RSA fingerprint popup',
      'Phone screen when USB is plugged in. Tick “Always allow from this computer”',
      'Trust the Mac'),
  PermissionItem('P6', 'Disable “Monitor apps installed via ADB”',
      'Developer options — only if a fix phase needs it',
      'Some fixes are blocked otherwise'),
  PermissionItem('P7', 'Permission to save raw logs in ~/honor90-scan/ on the Mac',
      'Mac', 'Evidence and history'),
  PermissionItem('P8', 'Permission to capture a bug report',
      'Mac — adb bugreport, ~50–150 MB, takes 3–5 min',
      'Deep analysis in Phase 6'),
  PermissionItem('P9', 'Permission to reproduce lag',
      'Phone — owner scrolls or opens apps while frame stats are recorded',
      'Catch jank live'),
];

class ScanPhase {
  const ScanPhase(
      this.number, this.title, this.purpose, this.commands, this.thresholds,
      this.demoResult, this.status);
  final int number;
  final String title;
  final String purpose;
  final List<String> commands;
  final String thresholds;
  final String demoResult;
  final String status; // healthy | warning | critical
}

const List<ScanPhase> phases = [
  ScanPhase(1, 'Device Profile', 'Model, OS, uptime, build',
      ['adb shell getprop | grep -E "ro.product|ro.build|ro.hardware"',
        'adb shell uptime', 'adb shell cat /proc/version'],
      'Outdated MagicOS build, or days/weeks of uptime.',
      'Honor 90 · MagicOS 8.0 · Android 14 · uptime 9 days',
      'warning'),
  ScanPhase(2, 'Storage', 'Free space, I/O, trim — the #1 cause of lag on UFS phones',
      ['adb shell df -h /data /storage/emulated', 'adb shell dumpsys diskstats',
        'adb shell sm get-fstrim-mode'],
      '/data > 85% used → severe lag risk. Write latency > 10 ms → degraded storage.',
      '/data 91% full · write latency 14 ms · 6 apps not speed-profile compiled',
      'critical'),
  ScanPhase(3, 'Memory', 'RAM, swap/zram, PSI, kills',
      ['adb shell cat /proc/meminfo', 'adb shell dumpsys meminfo',
        'adb shell cat /proc/pressure/memory', 'adb shell cat /proc/swaps'],
      'MemAvailable < 15% at idle → pressure. PSI memory some avg60 > 5 → stalls you can feel.',
      'MemAvailable 11% · PSI some avg60 7.2 · 34 LMK kills in 24 h',
      'critical'),
  ScanPhase(4, 'CPU & Thermal', 'Load, throttling, hot apps',
      ['adb shell dumpsys cpuinfo', 'adb shell top -b -n 3 -d 2 -m 20',
        'adb shell dumpsys thermalservice'],
      'Idle CPU > 25% → a background process misbehaving. Thermal ≥ 2 at idle, or > 45 °C → throttling.',
      'Idle CPU 18% · 41 °C at idle · big cores not throttled',
      'warning'),
  ScanPhase(5, 'App & Background Audit', 'Bloat, wakelocks, autostart',
      ['adb shell pm list packages -3 | wc -l',
        'adb shell dumpsys power | grep -iE "wake_lock|PARTIAL"',
        'adb shell dumpsys accessibility | grep -iE "enabled services"'],
      '> 120 user apps, or any “cleaner / booster / antivirus” apps cause lag. Accessibility services slow the whole UI.',
      '138 user apps · 6 persistent wakelocks · 1 booster app · 2 accessibility services',
      'critical'),
  ScanPhase(6, 'Graphics, Jank & ANRs', 'Frame stats, animations, ANRs',
      ['adb shell dumpsys gfxinfo com.hihonor.android.launcher',
        'adb shell dumpsys dropbox --print | grep -E "anr|crash"',
        'adb shell logcat -d -t 2000 | grep -iE "Choreographer.*Skipped|Davey!"'],
      'Janky frames > 10% → visible stutter. Skipped frames / Davey! → main thread blocked.',
      'Janky frames 18% · 90th percentile 34 ms · 2 ANRs in 24 h',
      'critical'),
  ScanPhase(7, 'Battery & Power', 'Health, power mode, drain apps',
      ['adb shell dumpsys battery',
        'adb shell settings get global low_power',
        'adb shell cat /sys/class/power_supply/battery/cycle_count'],
      'Power saver always on caps CPU and refresh rate. Battery health < 80% can trigger throttling.',
      'Power saver off · battery health 89% · cycle count 412',
      'healthy'),
];

class HealthScore {
  const HealthScore(this.name, this.score, this.note);
  final String name;
  final int score; // 0–10
  final String note;
}

const List<HealthScore> healthScores = [
  HealthScore('Storage', 4, '/data 91% full'),
  HealthScore('Memory', 5, 'PSI avg60 7.2'),
  HealthScore('CPU', 6, 'Idle 18%'),
  HealthScore('Thermal', 7, '41 °C idle'),
  HealthScore('Background', 3, '6 wakelocks, booster app'),
  HealthScore('Graphics', 4, 'Jank 18%'),
  HealthScore('Power', 6, 'Health 89%'),
];

class RootCause {
  const RootCause(this.rank, this.cause, this.evidence, this.impact, this.fix,
      this.reversible);
  final int rank;
  final String cause;
  final String evidence;
  final String impact;
  final String fix;
  final bool reversible;
}

const List<RootCause> rootCauses = [
  RootCause(1, 'Storage almost full', '/data 91% full, write latency 14 ms',
      'High', 'Free storage — delete files, clear caches', true),
  RootCause(2, 'Background overload', '6 persistent wakelocks, 138 apps, 1 booster app',
      'High', 'Disable the booster app, revoke background run for the worst apps', true),
  RootCause(3, 'Memory pressure', 'MemAvailable 11%, PSI avg60 7.2, 34 LMK kills / 24 h',
      'High', 'Reboot, then re-check; disable RAM Turbo only if swap is thrashing', true),
  RootCause(4, 'Graphics jank', 'Janky frames 18%, 2 ANRs in 24 h',
      'Medium', 'Animation scale to 0.5×, re-compile apps with bg-dexopt-job', true),
];

class FixItem {
  const FixItem(this.number, this.title, this.command, this.risk, this.undo);
  final int number;
  final String title;
  final String command;
  final String risk; // SAFE | CAUTION | RISKY
  final String undo;
}

const List<FixItem> fixes = [
  FixItem(1, 'Free storage', 'Owner deletes files; agent lists the biggest folders',
      'SAFE', 'n/a'),
  FixItem(2, 'Clear an app’s cache', 'adb shell pm trim-caches 999G (clears all app caches)',
      'SAFE', 'Rebuilds itself'),
  FixItem(3, 'Disable a bloat app', 'adb shell pm disable-user --user 0 <pkg>',
      'CAUTION', 'pm enable <pkg>'),
  FixItem(4, 'Uninstall a user app', 'adb shell pm uninstall --user 0 <pkg> (third-party only)',
      'CAUTION', 'Reinstall from the store'),
  FixItem(5, 'Re-compile apps (faster launches)', 'adb shell cmd package bg-dexopt-job',
      'SAFE', 'n/a — slow, heats the phone'),
  FixItem(6, 'Force trim / idle maintenance', 'adb shell sm idle-maint run', 'SAFE', 'n/a'),
  FixItem(7, 'Animation scale to 0.5×',
      'adb shell settings put global window_animation_scale 0.5 (and the other 2)',
      'SAFE', 'Set back to 1'),
  FixItem(8, 'Turn off power saver', 'adb shell settings put global low_power 0',
      'SAFE', 'Set back to 1'),
  FixItem(9, 'Revoke background run for an app',
      'adb shell cmd appops set <pkg> RUN_ANY_IN_BACKGROUND ignore',
      'CAUTION', '… allow — notifications may stop'),
  FixItem(10, 'Disable RAM Turbo (if swap is thrashing)',
      'Owner does it manually: Settings → Memory → RAM Turbo → Off, then reboots',
      'CAUTION', 'Toggle back on'),
  FixItem(11, 'Reboot', 'adb reboot', 'SAFE', 'n/a'),
];

const List<String> groundRules = [
  'Read-only first. Phases 1–6 only read data — change nothing during the scan.',
  'Ask before every change. One approval covers one action only.',
  '“Admin privileges” means ADB shell access. Do not root, unlock the bootloader, or flash anything.',
  'Never touch personal data — no SMS, contacts, photos, call logs, or app private data.',
  'Never uninstall or disable system packages (com.hihonor.*, com.android.*, gms, Qualcomm, launcher, keyboard) without a warning.',
  'Never factory reset, uninstall system packages, root, or edit /system or /vendor.',
];
