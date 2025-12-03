import 'package:flutter/material.dart';
import 'package:quizapp/ui/theme/theme.dart';

class QuestionCard extends StatelessWidget {
  final String questionText;
  final List<String> options;
  final int? selectedAnswer;
  final Function(int) onAnswerSelected;

  const QuestionCard({
    super.key,
    required this.questionText,
    required this.options,
    this.selectedAnswer,
    required this.onAnswerSelected,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Center(
          child: Text(
            questionText,
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
        ),
        SizedBox(height: 30),
        Expanded(
              child: ListView.builder(
                itemCount: options.length,
                itemBuilder: (context, index) {
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 16.0),
                    child: ElevatedButton(
                      onPressed: () => onAnswerSelected(index),
                      style: ElevatedButton.styleFrom(
                        padding: AppButtonStyles.defaultPadding,
                        backgroundColor: selectedAnswer == index
                            ? Colors.blue
                            : null,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(
                              AppButtonStyles.defaultBorderRadius),
                        ),
                      ),
                      child: Text(
                        options[index],
                        style: selectedAnswer == index
                            ? TextStyle(
                                fontSize: 18,
                                color: Colors.white,
                                fontWeight: FontWeight.w500,
                              )
                            : AppButtonStyles.defaultTextStyle,
                      ),
                    ),
                  );
                },
              ),
        ),
      ],
    );
  }
}