
import 'package:flutter/material.dart';
import '../widgets/instruction_tile.dart';

class InstructionsScreen extends StatelessWidget {
  const InstructionsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final category =
        ModalRoute.of(context)!.settings.arguments as String? ??
        'Technology';

    return Scaffold(

      appBar: AppBar(
        title: const Text('Quiz Instructions'),
        backgroundColor: const Color(0xFF5425A8),
        foregroundColor: Colors.white,
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Center(
              child: Icon(
                Icons.menu_book_rounded,
                size: 90,
                color: Color(0xFF5425A8),
              ),
            ),

            const SizedBox(height: 25),

            Text(
              '$category Quiz',
              style: const TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 25),

            const InstructionTile(
              icon: Icons.quiz,
              text: 'There are 10 questions in this quiz.',
            ),

            const InstructionTile(
              icon: Icons.timer,
              text: 'You have 30 seconds to answer each question.',
            ),

            const InstructionTile(
              icon: Icons.check_circle,
              text: 'Choose one correct answer.',
            ),

            const InstructionTile(
              icon: Icons.score,
              text: 'Your score will appear at the end.',
            ),

            const InstructionTile(
              icon: Icons.refresh,
              text: 'You can restart the quiz.',
            ),

            const SizedBox(height: 30),

            SizedBox(
              width: double.infinity,
              height: 55,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.pushNamed(
                    context,
                    '/quiz',
                    arguments: category,
                  );
                },

                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF5425A8),
                  foregroundColor: Colors.white,
                ),

                child: const Text(
                  "LET'S BEGIN",
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
