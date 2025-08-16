import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../data/models/question_model.dart';
import '../../domain/entities/chapter_entity.dart';
import '../bloc/add_chapter_bloc.dart';
import '../bloc/add_chapter_event.dart';
import '../bloc/add_chapter_state.dart';
import '../widgets/add_questions_button.dart';
import '../widgets/book_drop_down.dart';
import '../widgets/chapter_name_field.dart';
import '../widgets/chapter_text_field.dart';
import '../widgets/questions_slider.dart';
import '../widgets/save_button.dart';
import '../widgets/testament_dropdown.dart';

class AddChapterPage extends StatefulWidget {
  const AddChapterPage({super.key});

  @override
  State<AddChapterPage> createState() => _AddChapterPageState();
}

class _AddChapterPageState extends State<AddChapterPage> {
  final _formKey = GlobalKey<FormState>();

  List<QuestionModel> questions = [];
  final chapterNameController = TextEditingController();
  final chapterTextController = TextEditingController();
  String? selectedBook;
  String selectedTestament = "قديم"; // Default to Old Testament
  int numberOfQuestions = 1;

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(
          title: const Text("إضافة إصحاح جديد"),
          centerTitle: true,
        ),
        body: BlocConsumer<AddChapterBloc, AddChapterState>(
          listener: (context, state) {
            if (state is AddChapterSuccess) {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text("✅ تم إضافة الإصحاح")),
              );
              chapterNameController.clear();
              chapterTextController.clear();
              questions.clear();
              selectedBook = null;
              numberOfQuestions = 1;
              setState(() {});
            }
          },
          builder: (context, state) {
            return SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Form(
                key: _formKey,
                child: Card(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                  elevation: 6,

                  child: Padding(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        const Icon(Icons.menu_book_outlined, size: 50),
                        const SizedBox(height: 20),
                        TestamentDropdown(
                          value: selectedTestament,
                          onChanged: (v) =>
                              setState(() => selectedTestament = v!),
                        ),
                        const SizedBox(height: 10),
                        BookDropdown(
                          selectedTestament:
                              selectedTestament, // ✅ pass actual testament
                          value: selectedBook,
                          onChanged: (v) => setState(() => selectedBook = v),
                          label: "اختر السفر",
                          icon: Icons.menu_book,
                        ),

                        const SizedBox(height: 12),
                        ChapterNameField(
                          controller: chapterNameController,
                          label: "اسم الإصحاح",
                          icon: Icons.title,
                        ),
                        const SizedBox(height: 12),
                        ChapterTextField(
                          controller: chapterTextController,
                          label: "نص الإصحاح",
                          icon: Icons.notes,
                        ),
                        const SizedBox(height: 12),
                        QuestionsSlider(
                          label: "عدد الأسئلة",
                          icon: Icons.help_outline,
                          numberOfQuestions: numberOfQuestions,
                          onChanged: (v) => setState(() {
                            numberOfQuestions = v;
                            questions = [];
                          }),
                        ),
                        const SizedBox(height: 8),
                        AnimatedSwitcher(
                          duration: const Duration(milliseconds: 400),
                          transitionBuilder: (child, anim) => SlideTransition(
                            position: Tween<Offset>(
                              begin: const Offset(1, 0),
                              end: Offset.zero,
                            ).animate(anim),
                            child: child,
                          ),
                          child: AddQuestionsButton(
                            key: ValueKey(questions.length),
                            currentCount: questions.length,
                            targetCount: numberOfQuestions,
                            onAdd: (q) => setState(() => questions.add(q)),
                          ),
                        ),
                        const SizedBox(height: 30),
                        SaveButton(
                          text: "حفظ الإصحاح",
                          isLoading: state is AddChapterLoading,
                          onPressed: () {
                            if (!_formKey.currentState!.validate()) return;
                            if (selectedBook == null) return;
                            if (questions.length != numberOfQuestions) return;
                            context.read<AddChapterBloc>().add(
                              SubmitChapterEvent(
                                testament: selectedTestament,
                                bookName: selectedBook!,
                                chapter: ChapterEntity(
                                  name: chapterNameController.text,
                                  chapterText: chapterTextController.text,
                                  questions: questions,
                                ),
                              ),
                            );
                          },
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
