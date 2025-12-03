import 'package:flutter/material.dart';
import 'ui/quiz_app.dart';
import 'data/repositories/quiz_mock_repository.dart';

void main() {
  // 1 - Load the quiz data
  final repository = QuizMockRepository();
  final quiz = repository.loadQuiz();

  // 2 - Display the quiz
  runApp(QuizApp(quiz: quiz));
}
