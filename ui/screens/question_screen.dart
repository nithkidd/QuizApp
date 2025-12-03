import 'package:flutter/material.dart';
import 'package:quizapp/model/quiz_model.dart';
import 'package:quizapp/ui/theme/theme.dart';
import 'package:quizapp/ui/widgets/question_card.dart';

class QuestionScreen extends StatefulWidget {
  final Quiz quiz;
  final ValueChanged<Submission> onQuizComplete;

  const QuestionScreen({
    super.key,
    required this.quiz,
    required this.onQuizComplete,
  });

  @override
  State<QuestionScreen> createState() => _QuestionScreenState();
}

class _QuestionScreenState extends State<QuestionScreen> {
  int currentQuestionIndex = 0;
  int? selectedAnswer;
  List<Answer> answers = [];

  void onSelectedAnswer(int answerIndex) {
    setState(() {
      selectedAnswer = answerIndex;
    });

    // Store the answer
    final currentQuestion = widget.quiz.questions[currentQuestionIndex];
    final answer = Answer(
      playerChoice: answerIndex,
      questionId: currentQuestion.questionId,
    );
    answers.add(answer);
    goToNextQuestion();
  }

  void goToNextQuestion() {
    if (currentQuestionIndex < widget.quiz.questions.length - 1) {
      setState(() {
        currentQuestionIndex++;
        selectedAnswer = null;
      });
    } else {

      final submission = Submission(answers: answers);

      widget.onQuizComplete(submission);
    }
  }

  @override
  Widget build(BuildContext context) {
    final currentQuestion = widget.quiz.questions[currentQuestionIndex];

    return Scaffold(
      backgroundColor: AppColors.primary,
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: QuestionCard(
          questionText: currentQuestion.title,
          options: currentQuestion.multipleChoices,
          selectedAnswer: selectedAnswer,
          onAnswerSelected: onSelectedAnswer,
        ),
      ),
    );
  }
}
