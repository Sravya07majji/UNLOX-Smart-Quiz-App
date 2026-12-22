import 'dart:async';
import 'package:flutter/material.dart';
import '../data/questions.dart';
import '../models/question_model.dart';

class QuizScreen extends StatefulWidget {
  const QuizScreen({super.key});

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  static const int questionDuration = 30;

  int currentIndex = 0;
  int secondsLeft = questionDuration;
  Timer? questionTimer;

  late List<int?> selectedAnswers;
  late List<Question> quizQuestions;
  late String category;

  bool answerSubmitted = false;
  bool quizFinished = false;
  bool initialized = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (!initialized) {
      category = ModalRoute.of(context)!.settings.arguments as String? ?? 'Technology';
      quizQuestions = List<Question>.from(getQuestions(category))..shuffle();
      selectedAnswers = List<int?>.filled(quizQuestions.length, null);
      initialized = true;
      startQuestionTimer();
    }
  }

  void startQuestionTimer() {
    questionTimer?.cancel();
    secondsLeft = questionDuration;
    questionTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (!mounted || quizFinished) {
        timer.cancel();
        return;
      }
      if (secondsLeft > 1) {
        setState(() => secondsLeft--);
      } else {
        timer.cancel();
        setState(() {
          secondsLeft = 0;
          // A timed-out question stays unanswered and is counted as incorrect.
          answerSubmitted = true;
        });
        Future.delayed(const Duration(milliseconds: 900), () {
          if (mounted && !quizFinished) nextQuestion();
        });
      }
    });
  }

  void finishQuiz() {
    if (quizFinished) return;
    quizFinished = true;
    questionTimer?.cancel();
    int score = 0;
    for (int i = 0; i < quizQuestions.length; i++) {
      if (selectedAnswers[i] == quizQuestions[i].correctAnswer) score++;
    }
    Navigator.pushReplacementNamed(context, '/result', arguments: {
      'score': score,
      'total': quizQuestions.length,
      'category': category,
    });
  }

  void selectAnswer(int optionNumber) {
    if (answerSubmitted || secondsLeft == 0) return;
    setState(() {
      selectedAnswers[currentIndex] = optionNumber;
      answerSubmitted = true;
    });
    questionTimer?.cancel();
  }

  void nextQuestion() {
    if (currentIndex < quizQuestions.length - 1) {
      setState(() {
        currentIndex++;
        answerSubmitted = selectedAnswers[currentIndex] != null;
      });
      startQuestionTimer();
      if (answerSubmitted) questionTimer?.cancel();
    } else {
      finishQuiz();
    }
  }

  void previousQuestion() {
    if (currentIndex > 0) {
      setState(() {
        currentIndex--;
        answerSubmitted = selectedAnswers[currentIndex] != null;
      });
      startQuestionTimer();
      if (answerSubmitted) questionTimer?.cancel();
    }
  }

  @override
  void dispose() {
    questionTimer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final question = quizQuestions[currentIndex];
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final accent = const Color(0xFF5425A8);

    return Scaffold(
      appBar: AppBar(
        title: Text('$category Quiz'),
        backgroundColor: accent,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Question ${currentIndex + 1} of ${quizQuestions.length}',
                style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 15),
            LinearProgressIndicator(
              value: (currentIndex + 1) / quizQuestions.length,
              color: accent,
              backgroundColor: Theme.of(context).colorScheme.surfaceContainerHighest,
            ),
            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text('Time for this question', style: TextStyle(fontWeight: FontWeight.bold)),
                Text('00:${secondsLeft.toString().padLeft(2, '0')}',
                    style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold,
                        color: secondsLeft <= 10 ? Colors.red : accent)),
              ],
            ),
            const SizedBox(height: 25),
            Text(question.question,
                style: const TextStyle(fontSize: 23, fontWeight: FontWeight.bold)),
            const SizedBox(height: 25),
            Expanded(
              child: ListView.builder(
                itemCount: question.options.length,
                itemBuilder: (context, index) {
                  final optionNumber = index + 1;
                  final isSelected = selectedAnswers[currentIndex] == optionNumber;
                  final isCorrect = question.correctAnswer == optionNumber;
                  Color optionColor = Theme.of(context).colorScheme.surface;
                  Color borderColor = Theme.of(context).colorScheme.outlineVariant;
                  if (answerSubmitted && isCorrect) {
                    optionColor = Colors.green.withValues(alpha: 0.18);
                    borderColor = Colors.green;
                  } else if (answerSubmitted && isSelected && !isCorrect) {
                    optionColor = Colors.red.withValues(alpha: 0.18);
                    borderColor = Colors.red;
                  } else if (isSelected) {
                    optionColor = accent.withValues(alpha: 0.16);
                    borderColor = accent;
                  }
                  return GestureDetector(
                    onTap: () => selectAnswer(optionNumber),
                    child: Container(
                      margin: const EdgeInsets.only(bottom: 15),
                      padding: const EdgeInsets.all(18),
                      decoration: BoxDecoration(
                        color: optionColor,
                        borderRadius: BorderRadius.circular(15),
                        border: Border.all(color: borderColor, width: 2),
                      ),
                      child: Row(children: [
                        CircleAvatar(
                          radius: 16,
                          backgroundColor: accent,
                          child: Text('$optionNumber', style: const TextStyle(color: Colors.white)),
                        ),
                        const SizedBox(width: 15),
                        Expanded(child: Text(question.options[index], style: const TextStyle(fontSize: 16))),
                        if (answerSubmitted && isCorrect) const Icon(Icons.check_circle, color: Colors.green),
                        if (answerSubmitted && isSelected && !isCorrect) const Icon(Icons.cancel, color: Colors.red),
                      ]),
                    ),
                  );
                },
              ),
            ),
            if (answerSubmitted)
              Padding(
                padding: const EdgeInsets.only(bottom: 15),
                child: Text(
                  selectedAnswers[currentIndex] == question.correctAnswer
                      ? 'Correct Answer! Great job!'
                      : selectedAnswers[currentIndex] == null
                          ? 'Time is up! This question was not answered.'
                          : 'Wrong answer! Correct answer is shown in green.',
                  style: TextStyle(fontWeight: FontWeight.bold,
                      color: selectedAnswers[currentIndex] == question.correctAnswer ? Colors.green : Colors.red),
                ),
              ),
            Row(children: [
              Expanded(
                child: OutlinedButton(
                  onPressed: currentIndex == 0 ? null : previousQuestion,
                  child: const Text('PREVIOUS'),
                ),
              ),
              const SizedBox(width: 15),
              Expanded(
                child: ElevatedButton(
                  onPressed: nextQuestion,
                  style: ElevatedButton.styleFrom(backgroundColor: accent, foregroundColor: Colors.white),
                  child: Text(currentIndex == quizQuestions.length - 1 ? 'FINISH' : 'NEXT'),
                ),
              ),
            ]),
          ],
        ),
      ),
    );
  }
}
