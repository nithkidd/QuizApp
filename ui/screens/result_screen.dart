import 'package:flutter/material.dart';
import 'package:quizapp/model/quiz_model.dart';
import 'package:quizapp/ui/theme/theme.dart';
import 'package:quizapp/ui/widgets/app_button.dart';
import 'package:quizapp/ui/widgets/result_item.dart';

class ResultScreen extends StatelessWidget {
  final Quiz quiz;
  final Submission submission;
  final VoidCallback onRestart;

  const ResultScreen({
    super.key,
    required this.quiz,
    required this.submission,
    required this.onRestart,
  });

  int _calculateScore() {
    int score = 0;
    for (final answer in submission.answers) {
      final question = quiz.questions.firstWhere(
        (q) => q.questionId == answer.questionId,
      );
      if (answer.playerChoice == question.answerChoice) {
        score++;
      }
    }
    return score;
  }

  @override
  Widget build(BuildContext context) {
    final score = _calculateScore();
    final totalQuestions = quiz.questions.length;

    return Scaffold(
      backgroundColor: AppColors.primary,
      body: Padding(
        padding: const EdgeInsets.only(top: 50.0),
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(24.0),
              child: Text(
                "You answered $score on $totalQuestions !",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
                textAlign: TextAlign.center,
              ),
            ),
            Expanded(
              child: ListView.builder(
                itemCount: quiz.questions.length,
                itemBuilder: (context, index) {
                  final question = quiz.questions[index];
                  final answer = submission.answers.firstWhere(
                    (a) => a.questionId == question.questionId,
                  );
                  final isCorrect =
                      answer.playerChoice == question.answerChoice;

                  return ResultItem(
                    questionNumber: index + 1,
                    question: question,
                    answer: answer,
                    isCorrect: isCorrect,
                  );
                },
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(24.0),
              child: AppButton("Restart Quiz", onTap: onRestart),
            ),
          ],
        ),
      ),
    );
  }
}
