import 'package:flutter/material.dart';

class ChapterTextField extends StatelessWidget {
  final TextEditingController controller;
  final String label;
  final IconData icon;

  const ChapterTextField({
    super.key,
    required this.controller,
    this.label = "نص الإصحاح",
    this.icon = Icons.notes,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      maxLines: 5,
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: Icon(icon),
        alignLabelWithHint: true,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
      ),
      validator: (v) =>
          v == null || v.isEmpty ? "من فضلك أدخل نص الإصحاح" : null,
    );
  }
}
