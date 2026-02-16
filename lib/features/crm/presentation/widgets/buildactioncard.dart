import 'package:flutter/material.dart';

class BuildActionCard extends StatefulWidget {
  final IconData icon;
  final String label;
  final Color bgColor;
  final Color iconColor;
  final VoidCallback? ontap;
  const BuildActionCard({
    required this.icon,
    required this.label,
    required this.bgColor,
    required this.iconColor,
    required this.ontap,
    super.key,
  });

  @override
  State<BuildActionCard> createState() => _BuildActionCardState();
}

class _BuildActionCardState extends State<BuildActionCard> {
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: widget.bgColor,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: widget.iconColor.withOpacity(0.1)),
      ),
      child: GestureDetector(
        onTap: widget.ontap,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(widget.icon, color: widget.iconColor, size: 30),
            const SizedBox(height: 8),
            Text(
              widget.label,
              style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 14),
            ),
          ],
        ),
      ),
    );
    ;
  }
}
