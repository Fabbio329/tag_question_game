// lib/widgets/status_panel.dart
import 'package:flutter/material.dart';

class StatusPanel extends StatelessWidget {
  const StatusPanel({
    super.key,
    required this.knowledge,
    required this.trust,
    required this.energy,
  });
  final int knowledge;
  final int trust;
  final int energy;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: const Color(0xFF17243B).withValues(alpha: .96),
        border: Border.all(color: const Color(0x66E5B65C)),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'PLAYER STATUS',
            style: TextStyle(
              color: Color(0xFFE5B65C),
              fontSize: 10,
              letterSpacing: 1.5,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 12),
          _Bar(
            label: 'Knowledge',
            value: knowledge,
            color: const Color(0xFF55A5F2),
            icon: Icons.menu_book_outlined,
          ),
          const SizedBox(height: 10),
          _Bar(
            label: 'Trust',
            value: trust,
            color: const Color(0xFF52C49A),
            icon: Icons.favorite_border,
          ),
          const SizedBox(height: 10),
          _Bar(
            label: 'Energy',
            value: energy,
            color: const Color(0xFFE5B65C),
            icon: Icons.bolt,
          ),
        ],
      ),
    );
  }
}

class _Bar extends StatelessWidget {
  const _Bar({
    required this.label,
    required this.value,
    required this.color,
    required this.icon,
  });
  final String label;
  final int value;
  final Color color;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    final safe = value.clamp(0, 100);
    return Column(
      children: [
        Row(
          children: [
            Icon(icon, size: 15, color: color),
            const SizedBox(width: 7),
            Expanded(
              child: Text(
                label,
                style: const TextStyle(fontSize: 11, color: Colors.white70),
              ),
            ),
            Text(
              '$safe/100',
              style: const TextStyle(fontSize: 11, fontWeight: FontWeight.bold),
            ),
          ],
        ),
        const SizedBox(height: 5),
        ClipRRect(
          borderRadius: BorderRadius.circular(20),
          child: LinearProgressIndicator(
            value: safe / 100,
            minHeight: 6,
            backgroundColor: Colors.white12,
            valueColor: AlwaysStoppedAnimation(color),
          ),
        ),
      ],
    );
  }
}