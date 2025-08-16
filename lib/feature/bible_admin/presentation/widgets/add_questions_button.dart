import 'package:flutter/material.dart';

import '../../data/models/question_model.dart';

class AddQuestionsButton extends StatelessWidget {
  final int currentCount;
  final int targetCount;
  final Function(QuestionModel) onAdd;

  const AddQuestionsButton({
    super.key,
    required this.currentCount,
    required this.targetCount,
    required this.onAdd,
  });

  @override
  Widget build(BuildContext context) {
    return ElevatedButton.icon(
      icon: const Icon(Icons.add),
      label: Text("إضافة سؤال ($currentCount / $targetCount)"),
      style: ElevatedButton.styleFrom(
        backgroundColor: const Color(0xFFD4AF37), // اللون الذهبي للزر
        textStyle: const TextStyle(fontFamily: 'Cairo'),
      ),
      onPressed: (currentCount == targetCount)
          ? null
          : () async {
              final q = TextEditingController();
              final a1 = TextEditingController();
              final a2 = TextEditingController();
              final a3 = TextEditingController();
              final a4 = TextEditingController();
              String? correct;

              final model = await showDialog<QuestionModel>(
                context: context,
                builder: (context) {
                  return Directionality(
                    textDirection:
                        TextDirection.rtl, // RTL لجميع النصوص داخل Dialog
                    child: AlertDialog(
                      title: const Text(
                        "أضف سؤال جديد",
                        style: TextStyle(fontFamily: 'Cairo'),
                      ),
                      content: SingleChildScrollView(
                        child: Column(
                          children: [
                            TextField(
                              controller: q,
                              decoration: const InputDecoration(
                                labelText: "السؤال",
                              ),
                            ),
                            TextField(
                              controller: a1,
                              decoration: const InputDecoration(
                                labelText: "اختيار 1",
                              ),
                            ),
                            TextField(
                              controller: a2,
                              decoration: const InputDecoration(
                                labelText: "اختيار 2",
                              ),
                            ),
                            TextField(
                              controller: a3,
                              decoration: const InputDecoration(
                                labelText: "اختيار 3",
                              ),
                            ),
                            TextField(
                              controller: a4,
                              decoration: const InputDecoration(
                                labelText: "اختيار 4",
                              ),
                            ),
                            const SizedBox(height: 10),
                            StatefulBuilder(
                              builder: (context, setStateSB) {
                                // Listen to changes in the controllers and rebuild dropdown
                                a1.addListener(() => setStateSB(() {}));
                                a2.addListener(() => setStateSB(() {}));
                                a3.addListener(() => setStateSB(() {}));
                                a4.addListener(() => setStateSB(() {}));

                                final items = [
                                  a1.text,
                                  a2.text,
                                  a3.text,
                                  a4.text,
                                ].where((e) => e.isNotEmpty).toList();

                                return Card(
                                  child: DropdownButtonFormField<String>(
                                    initialValue:
                                        correct != null &&
                                            items.contains(correct)
                                        ? correct
                                        : null,
                                    decoration: const InputDecoration(
                                      labelText: "الإجابة الصحيحة",
                                      filled: true,
                                    ),
                                    dropdownColor: Theme.of(context)
                                        .colorScheme
                                        .primaryContainer
                                        .withOpacity(0.9),
                                    style: const TextStyle(
                                      color: Colors.black,
                                      fontFamily: 'Cairo',
                                    ),
                                    items: items
                                        .map(
                                          (t) => DropdownMenuItem(
                                            alignment: Alignment.centerRight,
                                            value: t,

                                            child: Text(
                                              t,
                                              textAlign: TextAlign.right,
                                            ),
                                          ),
                                        )
                                        .toList(),
                                    onChanged: (v) =>
                                        setStateSB(() => correct = v),
                                  ),
                                );
                              },
                            ),
                          ],
                        ),
                      ),
                      actions: [
                        TextButton(
                          child: const Text(
                            "إضافة",
                            style: TextStyle(fontFamily: 'Cairo'),
                          ),
                          onPressed: () {
                            if (q.text.isNotEmpty &&
                                a1.text.isNotEmpty &&
                                a2.text.isNotEmpty &&
                                a3.text.isNotEmpty &&
                                a4.text.isNotEmpty &&
                                correct != null) {
                              Navigator.pop(
                                context,
                                QuestionModel(
                                  question: q.text,
                                  answers: {
                                    a1.text: correct == a1.text,
                                    a2.text: correct == a2.text,
                                    a3.text: correct == a3.text,
                                    a4.text: correct == a4.text,
                                  },
                                ),
                              );
                            }
                          },
                        ),
                      ],
                    ),
                  );
                },
              );

              if (model != null) {
                onAdd(model);
              }
            },
    );
  }
}
