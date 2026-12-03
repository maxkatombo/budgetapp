import 'package:flutter/material.dart';

class LinearProgressWithText extends StatelessWidget {
  final double progress; // Value between 0.0 and 1.0

  const LinearProgressWithText({super.key, required this.progress});

  @override
  Widget build(BuildContext context) {
    final percentage = (progress * 100).toStringAsFixed(0);

    return ClipRRect(
      borderRadius: BorderRadius.circular(12),
      child: Stack(
        alignment: Alignment.center,
        children: [
          LinearProgressIndicator(
            value: progress,
            minHeight: 28,
            backgroundColor: Colors.grey.shade300,
            color: Colors.blue,
          ),
          Text(
            '$percentage%',
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
              shadows: [
                Shadow(
                  blurRadius: 2,
                  color: Colors.black45,
                  offset: Offset(0, 1),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
