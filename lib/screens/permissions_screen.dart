import 'package:flutter/material.dart';
import '../data/scan_data.dart';
import '../theme.dart';

class PermissionsScreen extends StatefulWidget {
  const PermissionsScreen({super.key});
  @override
  State<PermissionsScreen> createState() => _PermissionsScreenState();
}

class _PermissionsScreenState extends State<PermissionsScreen> {
  final Set<String> _confirmed = {};
  String _connectionResult = '';

  @override
  Widget build(BuildContext context) {
    final done = _confirmed.length;
    return ListView(
      padding: const EdgeInsets.fromLTRB(sidePadding, 16, sidePadding, 32),
      children: [
        const Text('Permissions checklist',
            style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.w800,
                color: AppColors.ink)),
        const SizedBox(height: 6),
        const Text(
            'Confirm each item in order, before starting. One at a time, from scan.md §2.',
            style: TextStyle(color: AppColors.muted, height: 1.5)),
        const SizedBox(height: 14),
        Row(
          children: [
            Expanded(
              child: ClipRRect(
                borderRadius: BorderRadius.circular(6),
                child: LinearProgressIndicator(
                    value: permissions.isEmpty ? 0 : done / permissions.length,
                    minHeight: 8,
                    backgroundColor: AppColors.surface2,
                    valueColor: const AlwaysStoppedAnimation<Color>(
                        AppColors.accent)),
              ),
            ),
            const SizedBox(width: 10),
            Text('$done / ${permissions.length} confirmed',
                style: const TextStyle(
                    fontWeight: FontWeight.w700, color: AppColors.ink)),
          ],
        ),
        const SizedBox(height: 8),
        ...permissions.map((p) {
          final checked = _confirmed.contains(p.id);
          return Card(
            color: AppColors.surface,
            margin: const EdgeInsets.only(bottom: 10),
            shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14)),
            child: CheckboxListTile(
              value: checked,
              onChanged: (v) => setState(() {
                if (v == true) {
                  _confirmed.add(p.id);
                } else {
                  _confirmed.remove(p.id);
                }
              }),
              title: Text('${p.id} · ${p.title}',
                  style: const TextStyle(
                      fontWeight: FontWeight.w700, color: AppColors.ink)),
              subtitle: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 4),
                  Text(p.where,
                      style: const TextStyle(color: AppColors.ink)),
                  Text('Why: ${p.why}',
                      style: const TextStyle(color: AppColors.muted)),
                ],
              ),
              controlAffinity: ListTileControlAffinity.leading,
              activeColor: AppColors.accent,
            ),
          );
        }),
        const SizedBox(height: 8),
        FilledButton.icon(
          onPressed: () => setState(() {
            _connectionResult =
                'adb devices -l\nList of devices attached\n\nNo device connected (demo). Connect the Honor 90 over USB, enable USB debugging (P3), allow ADB in “Charge only” mode (P4), and approve the RSA fingerprint popup (P5).';
          }),
          icon: const Icon(Icons.usb),
          label: const Text('Check connection'),
        ),
        if (_connectionResult.isNotEmpty) ...[
          const SizedBox(height: 12),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
                color: AppColors.surface,
                borderRadius: BorderRadius.circular(12)),
            child: Text(_connectionResult,
                style: const TextStyle(
                    fontFamily: 'monospace',
                    fontSize: 13,
                    color: AppColors.ink,
                    height: 1.5)),
          ),
        ],
      ],
    );
  }
}
