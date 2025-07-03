import 'package:flutter/material.dart';

class CustomProgressBar extends StatelessWidget {
  final double? progress;
  final double borderRadius;
  final Color? color;

  const CustomProgressBar({
    required this.progress,
    this.borderRadius = 25,
    this.color,
  });

  @override
  Widget build(BuildContext context) {
    // Ensure progress is between 0.0 and 1.0
    final double clampedProgress = (progress ?? 0).clamp(0.0, 1.0);

    return ClipRRect(
      borderRadius: BorderRadius.circular(borderRadius),
      child: Stack(
        alignment: AlignmentDirectional.center,
        children: [
          LinearProgressIndicator(
            value: clampedProgress,
            color: color ?? Theme.of(context).colorScheme.primary,
            minHeight: 100,
          ),
          Center(
            child: Text(
              '${(clampedProgress * 100).toStringAsFixed(0)}%', // Display progress as percentage
              style: TextStyle(
                color: Colors.white, // Change text color for better visibility
                fontWeight: FontWeight.bold,
                // fontSize: 24, // Adjust font size as needed
              ),
            ),
          ),
        ],
      ),
    );
  }
}