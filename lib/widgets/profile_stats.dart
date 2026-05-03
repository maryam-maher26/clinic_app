import 'package:flutter/material.dart';

class ProfileStats extends StatelessWidget {
  // The teal color from the image is roughly Color(0xFF00695C)
  final Color primary;

  const ProfileStats({
    super.key,
    this.primary = const Color(0xFF00695C),
  });

  Widget statItem(String value, String title) {
    return Container(
      width: 110, // Fixed width helps match the square-ish look in the image
      padding: const EdgeInsets.symmetric(vertical: 24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.03),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
        border: Border.all(
          color: const Color(0xFFF0F0F0), // Very light border as seen in the image
          width: 1,
        ),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            value,
            style: TextStyle(
              fontSize: 32, // Slightly larger to match visual prominence
              fontWeight: FontWeight.w800, // Extra bold for the numbers
              color: primary,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            title.toUpperCase(),
            style: const TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w700, // Bold weight for labels
              color: Color(0xFF757575), // Medium grey text
              letterSpacing: 1.2, // Increased spacing for that clean UI look
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      color: const Color(0xFFF8F9FA), // Light background to make the cards pop
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          statItem("12", "Visits"),
          statItem("4", "Active"),
          statItem("A+", "Blood"),
        ],
      ),
    );
  }
}