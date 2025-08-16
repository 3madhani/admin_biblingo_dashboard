import 'package:flutter/material.dart';

class ChapterNameField extends StatelessWidget {
  final TextEditingController controller;
  final String label;
  final IconData icon;

  const ChapterNameField({
    super.key,
    required this.controller,
    this.label = "اسم الإصحاح",
    this.icon = Icons.title,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: Icon(icon),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
      ),
      validator: (v) =>
          v == null || v.isEmpty ? "من فضلك أدخل اسم الإصحاح" : null,
    );
  }
}
