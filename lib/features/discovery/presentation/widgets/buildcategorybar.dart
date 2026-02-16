import 'package:flutter/material.dart';

class BuildCategoryBar extends StatefulWidget {
  const BuildCategoryBar({super.key});

  @override
  State<BuildCategoryBar> createState() => _BuildCategoryBarState();
}

class _BuildCategoryBarState extends State<BuildCategoryBar> {
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 60,
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: ListView(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 20),
        children: [
          _buildChip("All (142)", true),
          _buildChip("Apartments (89)", false),
          _buildChip("Houses (34)", false),
          _buildChip("Studios (19)", false),
        ],
      ),
    );
  }

  Widget _buildChip(String label, bool isSelected) {
    return Container(
      margin: const EdgeInsets.only(right: 10),
      padding: const EdgeInsets.symmetric(horizontal: 20),
      decoration: BoxDecoration(
        color: isSelected ? const Color(0xFF1E88E5) : const Color(0xFFF5F5F5),
        borderRadius: BorderRadius.circular(25),
      ),
      child: Center(
        child: Text(
          label,
          style: TextStyle(
            color: isSelected ? Colors.white : Colors.grey[700],
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}
