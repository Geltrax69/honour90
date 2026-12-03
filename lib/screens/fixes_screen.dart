import 'package:flutter/material.dart';
import '../data/scan_data.dart';
import '../theme.dart';

class FixesScreen extends StatefulWidget {
  const FixesScreen({super.key});
  @override
  State<FixesScreen> createState() => _FixesScreenState();
}

class _FixesScreenState extends State<FixesScreen> {
  final Set<int> _approved = {};

  Future<void> _askToApply(BuildContext context, FixItem fix) async {
    final messenger = ScaffoldMessenger.of(context);
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: AppColors.surface,
        title: Text(fix.title,
            style: const TextStyle(color: AppColors.ink)),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Command:\n${fix.command}',
                style: const TextStyle(
                    fontFamily: 'monospace',
                    fontSize: 13,
                    color: AppColors.ink,
                    height: 1.5)),
            const SizedBox(height: 10),
            Text('Risk: ${fix.risk} · Undo: ${fix.undo}',
                style: const TextStyle(color: AppColors.muted)),
            const SizedBox(height: 10),
            const Text(
                'This is a demo build — approving here records the choice and applies nothing to a real device.',
                style: TextStyle(color: AppColors.amber)),
          ],
        ),
        actions: [
          TextButton(
              onPressed: () => Navigator.of(ctx).pop(false),
              child: const Text('Cancel')),
          FilledButton(
              onPressed: () => Navigator.of(ctx).pop(true),
              child: const Text('Yes, approve')),
        ],
      ),
    );
    if (ok == true) {
      setState(() => _approved.add(fix.number));
      messenger.showSnackBar(SnackBar(
          content: Text('${fix.title} — approved (demo, not applied)')));
    }
  }

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.fromLTRB(sidePadding, 16, sidePadding, 32),
      children: [
        const Text('Fix plan',
            style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.w800,
                color: AppColors.ink)),
        const SizedBox(height: 6),
        const Text(
            'Pick the fixes to apply. Every step needs your approval first — one approval covers one action only.',
            style: TextStyle(color: AppColors.muted, height: 1.5)),
        const SizedBox(height: 6),
        const Text(
            'Never: factory reset, uninstall system packages, root, bootloader unlock, or edit /system or /vendor.',
            style: TextStyle(color: AppColors.rose, height: 1.5)),
        ...fixes.map((f) => Card(
              color: AppColors.surface,
              margin: const EdgeInsets.only(top: 12),
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14)),
              child: Padding(
                padding: const EdgeInsets.all(14),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        CircleAvatar(
                            radius: 14,
                            backgroundColor: AppColors.surface2,
                            child: Text('${f.number}',
                                style: const TextStyle(
                                    color: AppColors.ink,
                                    fontWeight: FontWeight.w800))),
                        const SizedBox(width: 10),
                        Expanded(
                            child: Text(f.title,
                                style: const TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w700,
                                    color: AppColors.ink))),
                        RiskChip(f.risk),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Text(f.command,
                        style: const TextStyle(
                            fontFamily: 'monospace',
                            fontSize: 13,
                            color: AppColors.ink,
                            height: 1.5)),
                    Text('Undo: ${f.undo}',
                        style: const TextStyle(color: AppColors.muted)),
                    const SizedBox(height: 10),
                    Align(
                      alignment: Alignment.centerRight,
                      child: _approved.contains(f.number)
                          ? const Chip(
                              label: Text('Approved (demo)'),
                              backgroundColor: AppColors.surface2)
                          : OutlinedButton(
                              onPressed: () => _askToApply(context, f),
                              child: const Text('Ask to apply')),
                    ),
                  ],
                ),
              ),
            )),
        const SizedBox(height: 16),
        const Text(
            'After fixes and a reboot, re-run Phases 3, 4 and 6 only, and compare MemAvailable, PSI, idle CPU, jank % and temperature before / after.',
            style: TextStyle(color: AppColors.muted, height: 1.5)),
      ],
    );
  }
}
