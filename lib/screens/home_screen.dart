import 'package:flutter/material.dart';
import '../data/scan_data.dart';
import '../theme.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen(
      {super.key, required this.onGoToScan, required this.onGoToPermissions});
  final VoidCallback onGoToScan;
  final VoidCallback onGoToPermissions;

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.fromLTRB(
          sidePadding, 16, sidePadding, 32),
      children: [
        Container(
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
              color: AppColors.surface,
              borderRadius: BorderRadius.circular(16)),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    width: 52,
                    height: 52,
                    decoration: BoxDecoration(
                        color: AppColors.accent.withValues(alpha: 0.15),
                        borderRadius: BorderRadius.circular(14)),
                    child: const Icon(Icons.smartphone,
                        color: AppColors.accent, size: 28),
                  ),
                  const SizedBox(width: 14),
                  const Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Honor 90',
                            style: TextStyle(
                                fontSize: 22,
                                fontWeight: FontWeight.w800,
                                color: AppColors.ink)),
                        SizedBox(height: 2),
                        Text('MagicOS 8.0 · Android 14',
                            style: TextStyle(color: AppColors.muted)),
                        Text('Snapdragon 7 Gen 1 Accelerated · UFS',
                            style: TextStyle(color: AppColors.muted)),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 14),
              Row(
                children: [
                  const Text('Overall health',
                      style: TextStyle(color: AppColors.muted)),
                  const Spacer(),
                  const Text('5.0 / 10',
                      style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.w800,
                          color: AppColors.amber)),
                  const SizedBox(width: 8),
                  const StatusChip('warning'),
                ],
              ),
              const SizedBox(height: 8),
              ClipRRect(
                borderRadius: BorderRadius.circular(6),
                child: LinearProgressIndicator(
                    value: 0.5,
                    minHeight: 8,
                    backgroundColor: AppColors.surface2,
                    valueColor: const AlwaysStoppedAnimation<Color>(
                        AppColors.amber)),
              ),
              const SizedBox(height: 10),
              const Text(
                  'Demo result — no phone is connected to this build. '
                  'These scores are sample data from scan.md, not a real scan.',
                  style: TextStyle(fontSize: 12, color: AppColors.muted)),
            ],
          ),
        ),
        const SectionTitle('Symptoms reported'),
        const Text(
            'General lag and slow UI. Stutter or jank while scrolling, switching apps, or animating. The phone feels slow most of the time, not only under heavy load.',
            style: TextStyle(color: AppColors.ink, height: 1.5)),
        const SectionTitle('Health scores'),
        ...healthScores.map((s) => Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: Row(
                children: [
                  SizedBox(
                      width: 100,
                      child: Text(s.name,
                          style: const TextStyle(color: AppColors.ink))),
                  Expanded(
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(6),
                      child: LinearProgressIndicator(
                          value: s.score / 10,
                          minHeight: 8,
                          backgroundColor: AppColors.surface2,
                          valueColor: AlwaysStoppedAnimation<Color>(
                              s.score <= 4
                                  ? AppColors.rose
                                  : s.score <= 6
                                      ? AppColors.amber
                                      : AppColors.green)),
                    ),
                  ),
                  const SizedBox(width: 10),
                  SizedBox(
                      width: 28,
                      child: Text('${s.score}',
                          textAlign: TextAlign.right,
                          style: const TextStyle(
                              fontWeight: FontWeight.w700,
                              color: AppColors.ink))),
                  const SizedBox(width: 8),
                  Expanded(
                      flex: 2,
                      child: Text(s.note,
                          style: const TextStyle(
                              fontSize: 12, color: AppColors.muted))),
                ],
              ),
            )),
        const SectionTitle('Start here'),
        Row(
          children: [
            Expanded(
              child: FilledButton(
                  onPressed: onGoToPermissions,
                  child: const Text('Permissions')),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: OutlinedButton(
                  onPressed: onGoToScan, child: const Text('Run scan')),
            ),
          ],
        ),
        const SectionTitle('Ground rules'),
        ...groundRules.map((r) => Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Icon(Icons.shield_outlined,
                      size: 18, color: AppColors.accent),
                  const SizedBox(width: 8),
                  Expanded(
                      child: Text(r,
                          style: const TextStyle(
                              color: AppColors.ink, height: 1.45))),
                ],
              ),
            )),
      ],
    );
  }
}
