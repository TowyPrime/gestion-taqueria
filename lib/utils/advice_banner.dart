import 'package:flutter/material.dart';

class AdviceBanner extends StatelessWidget {
  final String message;
  final IconData icon;
  final bool isCharging;

  const AdviceBanner({
    required this.message,
    required this.icon,
    this.isCharging = false,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      color: Colors.amber.shade100,
      padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          if (isCharging)
            const SizedBox(
              width: 16,
              height: 16,
              child: CircularProgressIndicator(strokeWidth: 2),
            ),
          const SizedBox(width: 12),
          Icon(icon),
          const SizedBox(width: 8),
          Text(
            message,
            style: TextStyle(
              fontWeight: FontWeight.bold,
              color: Colors.black87,
            ),
          ),
        ],
      ),
    );
  }
}
