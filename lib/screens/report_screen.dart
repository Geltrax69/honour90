import 'package:flutter/material.dart';
import '../data/scan_data.dart';
import '../theme.dart';

class ReportScreen extends StatelessWidget {
  const ReportScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.fromLTRB(sidePadding, 16, sidePadding, 32),
      children: [
        const Text('Scan report',
            style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.w800,
                color: AppColors.ink)),
        const SizedBox(height: 6),
        const Text('Demo report — sample data from scan.md, not a real scan.',
            style: TextStyle(color: AppColors.muted)),
        const SectionTitle('Verdict'),
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
              color: AppColors.surface,
              borderRadius: BorderRadius.circular(14)),
          child: const Text(
              'Your Honor 90 lags because storage is 91% full and background apps keep waking it up. '
              'Memory pressure and graphics jank follow from those two causes. '
              'Freeing storage and taming background apps should recover most of the speed — no hardware fault is visible in this sample.',
              style: TextStyle(color: AppColors.ink, height: 1.55)),
        ),
        const SectionTitle('Health scores'),
        ...healthScores.map((s) => Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: Row(
                children: [
                  SizedBox(
                      width: 110,
                      child: Text(s.name,
                          style: const TextStyle(color: AppColors.ink))),
                  Text('${s.score} / 10',
                      style: const TextStyle(
                          fontWeight: FontWeight.w700,
                          color: AppColors.ink)),
                  const SizedBox(width: 10),
                  Expanded(
                      child: Text(s.note,
                          style: const TextStyle(color: AppColors.muted))),
                ],
              ),
            )),
        const SectionTitle('Top root causes'),
        ...rootCauses.map((c) => Card(
              color: AppColors.surface,
              margin: const EdgeInsets.only(bottom: 10),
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
                            backgroundColor: AppColors.accent,
                            child: Text('${c.rank}',
                                style: const TextStyle(
                                    color: Colors.black,
                                    fontWeight: FontWeight.w800))),
                        const SizedBox(width: 10),
                        Expanded(
                            child: Text(c.cause,
                                style: const TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w700,
                                    color: AppColors.ink))),
                        StatusChip(c.impact == 'High' ? 'critical' : 'warning'),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Text('Evidence: ${c.evidence}',
                        style: const TextStyle(color: AppColors.ink)),
                    Text('Fix: ${c.fix}',
                        style: const TextStyle(color: AppColors.ink)),
                    Text('Reversible: ${c.reversible ? 'Yes' : 'No'}',
                        style: const TextStyle(color: AppColors.muted)),
                  ],
                ),
              ),
            )),
        const SectionTitle('Things I could NOT check'),
        const Text(
            '• Root-only checks (skipped — no root).\n'
            '• A genuine bug report (needs permission P8).\n'
            '• Live frame stats (needs permission P9 — owner reproducing lag).',
            style: TextStyle(color: AppColors.ink, height: 1.6)),
        const SectionTitle('Raw data index'),
        const Text(
            'Demo only — a real scan saves every command output to ~/honor90-scan/<timestamp>/ (meminfo, diskstats, gfxinfo, logcat, bugreport.zip).',
            style: TextStyle(color: AppColors.muted, height: 1.5)),
      ],
    );
  }
}
