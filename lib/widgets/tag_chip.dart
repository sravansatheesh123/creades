import 'package:flutter/material.dart';

class TagChip extends StatelessWidget {
  final String label;
  const TagChip({required this.label, Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final color = Colors.primaries[label.hashCode % Colors.primaries.length];
    return Chip(label: Text(label), backgroundColor: color.shade100);
  }
}
