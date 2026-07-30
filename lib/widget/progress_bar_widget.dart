import 'package:flutter/material.dart';

Widget progessBar(String title, Color? colors, int value) {
  final percent = (value.clamp(0, 100)) / 100;
  return Padding(
    padding: const EdgeInsets.symmetric(vertical: 8),
    child: Column(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(
            color: Colors.black87,
            fontWeight: FontWeight.w700,
            fontSize: 14,
            letterSpacing: 0.2,
          ),
        ),
        const SizedBox(height: 8),
        ClipRRect(
          borderRadius: BorderRadius.circular(20),
          child: LinearProgressIndicator(
            value: percent,
            color: colors ?? Colors.red,
            minHeight: 12,
            backgroundColor: Colors.grey[200],
          ),
        ),
      ],
    ),
  );
}
