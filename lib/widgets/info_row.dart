import 'package:baber_zin_app/theme/app_colors.dart';
import 'package:flutter/material.dart';

// Icon with a line of text, used for address, hours, prices and barbers.
class InfoRow extends StatelessWidget {
  final IconData icon;
  final String text;
  final Color iconColor;

  const InfoRow({
    super.key,
    required this.icon,
    required this.text,
    this.iconColor = kAccent,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, color: iconColor, size: 20),
        const SizedBox(width: 8),
        Expanded(
          child: Text(
            text,
            style: const TextStyle(color: kTextMuted, fontSize: 14),
          ),
        ),
      ],
    );
  }
}
