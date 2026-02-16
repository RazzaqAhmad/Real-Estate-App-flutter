import 'package:flutter/material.dart';

class BuildAmenitiesGrid extends StatelessWidget {
  final List<String> amenities;
  const BuildAmenitiesGrid({super.key, required this.amenities});
  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 16,
      runSpacing: 12,
      children: amenities.map((e) {
        return SizedBox(
          width: (MediaQuery.of(context).size.width - 48) / 2,
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(
                Icons.check_circle,
                color: Color(0xFF10B981),
                size: 18,
              ),
              const SizedBox(width: 8),
              Flexible(child: Text(e)),
            ],
          ),
        );
      }).toList(),
    );
  }
}
