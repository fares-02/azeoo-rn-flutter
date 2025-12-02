import 'package:flutter/material.dart';

/// Widget pour afficher une statistique du profil
class ProfileStatItem extends StatelessWidget {
  final String value;
  final String label;
  final IconData? icon;

  const ProfileStatItem({
    super.key,
    required this.value,
    required this.label,
    this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        if (icon != null) ...[
          Icon(
            icon,
            color: const Color(0xFFFF9500),
            size: 24,
          ),
          const SizedBox(height: 8),
        ],
        Text(
          value,
          style: const TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.bold,
            color: Color(0xFF2D3748),
          ),
        ),
        const SizedBox(height: 4),
        Text(
          label,
          style: TextStyle(
            fontSize: 13,
            color: Colors.grey[600],
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }
}