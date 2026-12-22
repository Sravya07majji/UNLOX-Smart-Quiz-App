
import 'package:flutter/material.dart';
import '../data/score_storage.dart';

class ResultScreen extends StatefulWidget {
  const ResultScreen({super.key});

  @override
  State<ResultScreen> createState() => _ResultScreenState();
}

class _ResultScreenState extends State<ResultScreen> {
  int score = 0;
  int total = 0;
  int highScore = 0;

  String category = 'Technology';
  bool initialized = false;
  bool loading = true;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();

    if (!initialized) {
      final args =
          ModalRoute.of(context)!.settings.arguments
              as Map<String, dynamic>;

      score = args['score'] as int;
      total = args['total'] as int;
      category = args['category'] as String;

      initialized = true;
      loadHighScore();
    }
  }

  Future<void> loadHighScore() async {
    await ScoreStorage.saveHighScore(category, score);

    final best = await ScoreStorage.getHighScore(category);

    if (mounted) {
      setState(() {
        highScore = best;
        loading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final percentage =
        total == 0 ? 0 : (score / total * 100).round();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Quiz Results'),
        backgroundColor: const Color(0xFF5425A8),
        foregroundColor: Colors.white,
        automaticallyImplyLeading: false,
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(25),
          child: loading
              ? const CircularProgressIndicator()
              : Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(
                      Icons.emoji_events,
                      size: 85,
                      color: Colors.amber,
                    ),
                    const SizedBox(height: 15),

                    const Text(
                      'Quiz Completed!',
                      style: TextStyle(
                        fontSize: 27,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 10),

                    Text(
                      '$category Quiz',
                      style: const TextStyle(fontSize: 18),
                    ),

                    const SizedBox(height: 25),

                    Text(
                      '$score / $total',
                      style: const TextStyle(
                        fontSize: 45,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    Text(
                      'Your Score: $percentage%',
                      style: const TextStyle(fontSize: 18),
                    ),

                    const SizedBox(height: 20),

                    Text(
                      'Correct Answers: $score',
                      style: const TextStyle(
                        fontSize: 17,
                        color: Colors.green,
                      ),
                    ),

                    Text(
                      'Incorrect Answers: ${total - score}',
                      style: const TextStyle(
                        fontSize: 17,
                        color: Colors.red,
                      ),
                    ),

                    const SizedBox(height: 25),

                    Card(
                      child: ListTile(
                        leading: const Icon(
                          Icons.emoji_events,
                          color: Colors.amber,
                        ),
                        title: const Text('Your Highest Score'),
                        trailing: Text(
                          '$highScore / $total',
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 18,
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(height: 25),

                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: () {
                          Navigator.pushReplacementNamed(
                            context,
                            '/instructions',
                            arguments: category,
                          );
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF5425A8),
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.all(15),
                        ),
                        child: const Text('RESTART QUIZ'),
                      ),
                    ),

                    const SizedBox(height: 10),

                    SizedBox(
                      width: double.infinity,
                      child: OutlinedButton(
                        onPressed: () {
                          Navigator.pushNamedAndRemoveUntil(
                            context,
                            '/',
                            (route) => false,
                          );
                        },
                        child: const Text('BACK TO HOME'),
                      ),
                    ),
                  ],
                ),
        ),
      ),
    );
  }
}
