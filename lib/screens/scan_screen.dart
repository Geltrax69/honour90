import 'package:flutter/material.dart';
import '../data/scan_data.dart';
import '../theme.dart';

class ScanScreen extends StatefulWidget {
  const ScanScreen({super.key});
  @override
  State<ScanScreen> createState() => _ScanScreenState();
}

class _ScanScreenState extends State<ScanScreen> {
  bool _running = false;
  double _progress = 0;
  final Set<int> _done = {};

  Future<void> _runScan() async {
    setState(() {
      _running = true;
      _progress = 0;
      _done.clear();
    });
    for (var i = 0; i < phases.length; i++) {
      await Future<void>.delayed(const Duration(milliseconds: 350));
      if (!mounted) return;
      setState(() {
        _done.add(phases[i].number);
        _progress = (i + 1) / phases.length;
      });
    }
    setState(() => _running = false);
  }

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.fromLTRB(sidePadding, 16, sidePadding, 32),
      children: [
        const Text('Scan — Phases 1–7',
            style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.w800,
                color: AppColors.ink)),
        const SizedBox(height: 6),
        const Text(
            'Read-only. Phases 1–6 only read data — nothing is changed on the device during the scan.',
            style: TextStyle(color: AppColors.muted, height: 1.5)),
        const SizedBox(height: 14),
        FilledButton.icon(
          onPressed: _running ? null : _runScan,
          icon: const Icon(Icons.play_arrow),
          label: Text(_running ? 'Scanning…' : 'Run scan (demo)'),
        ),
        if (_running || _progress > 0) ...[
          const SizedBox(height: 12),
          LinearProgressIndicator(
              value: _progress,
              minHeight: 8,
              backgroundColor: AppColors.surface2,
              valueColor:
                  const AlwaysStoppedAnimation<Color>(AppColors.accent)),
          const SizedBox(height: 6),
          Text('${_done.length} / ${phases.length} phases done',
              style: const TextStyle(color: AppColors.muted)),
        ],
        ...phases.map((p) => Card(
              color: AppColors.surface,
              margin: const EdgeInsets.only(top: 12),
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14)),
              child: ExpansionTile(
                title: Text('Phase ${p.number} · ${p.title}',
                    style: const TextStyle(
                        fontWeight: FontWeight.w700, color: AppColors.ink)),
                subtitle: Text(p.purpose,
                    style: const TextStyle(color: AppColors.muted)),
                trailing: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    if (_done.contains(p.number))
                      const Icon(Icons.check_circle,
                          color: AppColors.green, size: 20),
                    const SizedBox(width: 8),
                    StatusChip(p.status),
                  ],
                ),
                children: [
                  Padding(
                    padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text('Commands',
                            style: TextStyle(
                                fontWeight: FontWeight.w700,
                                color: AppColors.ink)),
                        const SizedBox(height: 6),
                        Container(
                          width: double.infinity,
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                              color: AppColors.bg,
                              borderRadius: BorderRadius.circular(10)),
                          child: Text(p.commands.join('\n'),
                              style: const TextStyle(
                                  fontFamily: 'monospace',
                                  fontSize: 12.5,
                                  color: AppColors.ink,
                                  height: 1.6)),
                        ),
                        const SizedBox(height: 10),
                        Text('Thresholds: ${p.thresholds}',
                            style: const TextStyle(
                                color: AppColors.muted, height: 1.45)),
                        const SizedBox(height: 8),
                        Text('Demo result: ${p.demoResult}',
                            style: const TextStyle(
                                color: AppColors.ink, height: 1.45)),
                      ],
                    ),
                  ),
                ],
              ),
            )),
      ],
    );
  }
}
