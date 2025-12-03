import 'package:flutter/material.dart';
import 'package:quizapp/ui/theme/theme.dart';
import 'package:quizapp/ui/widgets/app_button.dart';

class WelcomeScreen extends StatelessWidget {
  final VoidCallback onStartQuiz;

  const WelcomeScreen({super.key, required this.onStartQuiz});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primary,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset('assets/quiz-logo.png', width: 300, height: 300),
            SizedBox(height: 40),
            AppButton(
              "Start Quiz",
              onTap: onStartQuiz,
            ),
          ],
        ),
      ),
    );
  }
}
