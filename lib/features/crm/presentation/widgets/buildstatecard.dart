import 'package:flutter/material.dart';

class BuildStateCard extends StatefulWidget {
  final String? label;
  final String? name;
  const BuildStateCard({this.label, this.name, super.key});

  @override
  State<BuildStateCard> createState() => _BuildStateCardState();
}

class _BuildStateCardState extends State<BuildStateCard> {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 100,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.2),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            widget.label.toString(),
            style: const TextStyle(
              color: Colors.white,
              fontSize: 13,
              height: 1.2,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            widget.name.toString(),
            style: const TextStyle(
              color: Colors.white,
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
    ;
  }
}
