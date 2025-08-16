import 'package:flutter/material.dart';

class QuestionsSlider extends StatelessWidget {
  final int numberOfQuestions;
  final Function(int) onChanged;
  final String label;
  final IconData icon;

  const QuestionsSlider({
    super.key,
    required this.numberOfQuestions,
    required this.onChanged,
    this.label = "عدد الأسئلة",
    this.icon = Icons.help_outline,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(icon),
            const SizedBox(width: 8),
            Text(label, style: const TextStyle(fontWeight: FontWeight.bold)),
          ],
        ),
        Slider(
          min: 1,
          max: 10,
          divisions: 9,
          value: numberOfQuestions.toDouble(),
          label: numberOfQuestions.toString(),
          onChanged: (v) => onChanged(v.toInt()),
        ),
        Text("عدد الأسئلة الحالي: $numberOfQuestions"),
      ],
    );
  }
}
