import 'package:flutter/material.dart';

class TestamentDropdown extends StatelessWidget {
  final String? value;
  final Function(String?) onChanged;

  const TestamentDropdown({
    super.key,
    required this.value,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    const testaments = ["قديم", "جديد"];

    return DropdownButtonFormField<String>(
      decoration: InputDecoration(
        labelText: "اختر العهد",
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
      ),
      alignment: AlignmentGeometry.centerRight,
      initialValue: testaments.contains(value)
          ? value
          : null, // ✅ ensures value exists
      items: testaments
          .map(
            (t) => DropdownMenuItem<String>(
              alignment: Alignment.centerRight,
              value: t,
              child: Text(t, textAlign: TextAlign.right),
            ),
          )
          .toList(),
      onChanged: onChanged,
      validator: (v) => v == null ? "من فضلك اختر العهد" : null,
    );
  }
}
