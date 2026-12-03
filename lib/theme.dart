import 'package:flutter/material.dart';

class AppColors {
  static const bg = Color(0xFF10151A);
  static const surface = Color(0xFF1B232C);
  static const surface2 = Color(0xFF232E38);
  static const ink = Color(0xFFE8EEF2);
  static const muted = Color(0xFF8A9BA8);
  static const line = Color(0xFF2E3B47);
  static const accent = Color(0xFF35C4A8);
  static const amber = Color(0xFFE8A13D);
  static const rose = Color(0xFFE56A5A);
  static const green = Color(0xFF4CAF7D);
}

const double sidePadding = 20;

Color statusColor(String status) {
  switch (status) {
    case 'critical':
      return AppColors.rose;
    case 'warning':
      return AppColors.amber;
    default:
      return AppColors.green;
  }
}

String statusLabel(String status) {
  switch (status) {
    case 'critical':
      return 'Critical';
    case 'warning':
      return 'Warning';
    default:
      return 'Healthy';
  }
}

class SectionTitle extends StatelessWidget {
  const SectionTitle(this.text, {super.key});
  final String text;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 20, bottom: 10),
      child: Text(text,
          style: const TextStyle(
              fontSize: 17, fontWeight: FontWeight.w700, color: AppColors.ink)),
    );
  }
}

class StatusChip extends StatelessWidget {
  const StatusChip(this.status, {super.key});
  final String status;
  @override
  Widget build(BuildContext context) {
    final c = statusColor(status);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
          color: c.withValues(alpha: 0.15),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: c.withValues(alpha: 0.5))),
      child: Text(statusLabel(status),
          style: TextStyle(
              fontSize: 12, fontWeight: FontWeight.w600, color: c)),
    );
  }
}

class RiskChip extends StatelessWidget {
  const RiskChip(this.risk, {super.key});
  final String risk;
  @override
  Widget build(BuildContext context) {
    final c = risk == 'CAUTION' ? AppColors.amber : AppColors.green;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
          color: c.withValues(alpha: 0.15),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: c.withValues(alpha: 0.5))),
      child: Text(risk,
          style: TextStyle(
              fontSize: 12, fontWeight: FontWeight.w700, color: c)),
    );
  }
}
