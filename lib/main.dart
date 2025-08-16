import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';

import 'core/utils/get_it_services.dart';
import 'feature/bible_admin/presentation/bloc/add_chapter_bloc.dart';
import 'feature/bible_admin/presentation/pages/add_chapter_page.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  await init();

  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Bible Admin',

      theme: ThemeData(
        fontFamily: GoogleFonts.cairo().fontFamily,
        primaryColor: const Color(0xFFB8860B), // الذهبي الغامق
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFFB8860B),
          primary: const Color(0xFFB8860B),
          secondary: const Color(0xFFB8860B),
        ),
        textTheme: GoogleFonts.cairoTextTheme(Theme.of(context).textTheme),
        appBarTheme: AppBarTheme(
          backgroundColor: const Color(0xFFB8860B),
          elevation: 0,
          titleTextStyle: GoogleFonts.cairo(
            color: Colors.white,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFFB8860B),
            foregroundColor: Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            textStyle: GoogleFonts.cairo(fontWeight: FontWeight.bold),
          ),
        ),
      ),
      home: BlocProvider(
        create: (_) => sl<AddChapterBloc>(),
        child: AddChapterPage(),
      ),
    );
  }
}
