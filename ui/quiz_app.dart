import 'package:flutter/material.dart';
import 'package:quizapp/model/quiz_model.dart';
import 'package:quizapp/ui/screens/welcome_screen.dart';
import 'package:quizapp/ui/screens/question_screen.dart';
import 'package:quizapp/ui/screens/result_screen.dart';

enum Screen { welcome, question, result }

class QuizApp extends StatefulWidget {
  final Quiz quiz;

  const QuizApp({super.key, required this.quiz});

  @override
  State<QuizApp> createState() => _QuizAppState();
}

class _QuizAppState extends State<QuizApp> {
  Screen currentScreen = Screen.welcome;
  Submission? quizSubmission;

  void showWelcomeScreen() {
    setState(() {
      currentScreen = Screen.welcome;
      quizSubmission = null;
    });
  }

  void showQuestionScreen() {
    setState(() {
      currentScreen = Screen.question;
    });
  }

  void showResultScreen(Submission submission) {
    setState(() {
      currentScreen = Screen.result;
      quizSubmission = submission;
    });
  }

  @override
  Widget build(BuildContext context) {
    Widget screen;

    switch (currentScreen) {
      case Screen.welcome:
        screen = WelcomeScreen(onStartQuiz: showQuestionScreen);
        break;
      case Screen.question:
        screen = QuestionScreen(
          quiz: widget.quiz,
          onQuizComplete: showResultScreen,
        );
        break;
      case Screen.result:
        screen = ResultScreen(
          quiz: widget.quiz,
          submission: quizSubmission!,
          onRestart: showWelcomeScreen,
        );
        break;
    }

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: screen,
    );
  }
}
