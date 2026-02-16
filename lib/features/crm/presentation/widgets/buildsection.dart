import 'package:flutter/material.dart';

class BuildSectionHeader extends StatefulWidget {
  final VoidCallback? nav;
  final String title;
  final String action;
  const BuildSectionHeader({
    required this.title,
    required this.action,
    this.nav,
    super.key,
  });

  @override
  State<BuildSectionHeader> createState() => _BuildSectionHeaderState();
}

class _BuildSectionHeaderState extends State<BuildSectionHeader> {
  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          widget.title,
          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        TextButton(
          onPressed: widget.nav,
          child: Text(
            widget.action,
            style: const TextStyle(color: Color(0xFF2563EB)),
          ),
        ),
      ],
    );
    ;
  }
}
