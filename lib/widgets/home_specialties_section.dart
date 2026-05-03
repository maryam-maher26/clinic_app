import 'package:flutter/material.dart';

class SpecialtiesSection extends StatelessWidget {
  const SpecialtiesSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text('Specialties', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            Text('VIEW ALL', style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: Colors.teal[700])),
          ],
        ),
        const SizedBox(height: 20),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: const [
              _SpecialtyIcon(icon: Icons.medical_services_outlined, label: 'General'),
              _SpecialtyIcon(icon: Icons.favorite_border, label: 'Cardiology'),
              _SpecialtyIcon(icon: Icons.health_and_safety_outlined, label: 'Dental'),
              _SpecialtyIcon(icon: Icons.water_drop_outlined, label: 'Dermatology'),
            ],
          ),
        ),
      ],
    );
  }
}

class _SpecialtyIcon extends StatelessWidget {
  final IconData icon;
  final String label;
  const _SpecialtyIcon({required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(right: 20),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(color: const Color(0xFFEDF2F7), borderRadius: BorderRadius.circular(12)),
            child: Icon(icon, color: Colors.teal[800], size: 28),
          ),
          const SizedBox(height: 8),
          Text(label, style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w600)),
        ],
      ),
    );
  }
}