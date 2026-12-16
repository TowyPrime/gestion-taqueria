import 'package:flutter/material.dart';

class AdviceBanner extends StatelessWidget {
  final String message;
  final IconData? icon;
  final Color backgroundColor;
  final bool isLoading;

  const AdviceBanner({
    required this.message,
    this.icon,
    this.isLoading = false,
    this.backgroundColor = Colors.amber,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      color: backgroundColor,
      padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          if (isLoading)
            const SizedBox(
              width: 16,
              height: 16,
              child: CircularProgressIndicator(strokeWidth: 2),
            ),
          const SizedBox(width: 12),
          if (icon != null) Icon(icon),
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
