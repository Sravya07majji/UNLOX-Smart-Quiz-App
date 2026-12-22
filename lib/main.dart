import 'package:flutter/material.dart';
import 'screens/home_screen.dart';
import 'screens/instructions_screen.dart';
import 'screens/quiz_screen.dart';
import 'screens/result_screen.dart';

final ValueNotifier<ThemeMode> appThemeMode = ValueNotifier(ThemeMode.light);

void main() {
  runApp(const UnloxApp());
}

class UnloxApp extends StatelessWidget {
  const UnloxApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<ThemeMode>(
      valueListenable: appThemeMode,
      builder: (context, mode, child) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          title: 'UNLOX Smart Quiz',
          themeMode: mode,
          theme: ThemeData(
            colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF5425A8)),
            scaffoldBackgroundColor: const Color(0xFFF7F5FF),
            useMaterial3: true,
          ),
          darkTheme: ThemeData(
            brightness: Brightness.dark,
            colorScheme: ColorScheme.fromSeed(
              seedColor: const Color(0xFF9B7AE8),
              brightness: Brightness.dark,
            ),
            useMaterial3: true,
          ),
          initialRoute: '/',
          routes: {
            '/': (context) => const HomeScreen(),
            '/instructions': (context) => const InstructionsScreen(),
            '/quiz': (context) => const QuizScreen(),
            '/result': (context) => const ResultScreen(),
          },
        );
      },
    );
  }
}
