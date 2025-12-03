import 'package:flutter/material.dart';
import 'package:quizapp/model/quiz_model.dart';
import 'package:quizapp/ui/widgets/question_identifier.dart';

class ResultItem extends StatelessWidget {
  final int questionNumber;
  final Question question;
  final Answer answer;
  final bool isCorrect;

  const ResultItem({
    super.key,
    required this.questionNumber,
    required this.question,
    required this.answer,
    required this.isCorrect,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          
          QuestionIdentifier(
            questionNumber: questionNumber,
            isCorrect: isCorrect,
          ),
          SizedBox(width: 16),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  question.title,
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 8),
                // Answer options
                ListView.builder(
                  shrinkWrap: true,
                  physics: NeverScrollableScrollPhysics(),
                  itemCount: question.multipleChoices.length,
                  itemBuilder: (context, optionIndex) {
                    String optionText = question.multipleChoices[optionIndex];

                    bool isUserAnswer = optionIndex == answer.playerChoice;
                    bool isCorrectAnswer = optionIndex == question.answerChoice;

                    Color textColor = Colors.white;
                    Color checkmarkColor = Colors.black;
                    bool showCheckmark = false;

                    if (isUserAnswer && !isCorrect) {
                      textColor = Colors.red;
                    }

                    if (isCorrectAnswer) {
                      showCheckmark = true;

                      if (isCorrect) {
                        textColor = Colors.green[300]!;
                      }
                    }

                    return Padding(
                      padding: const EdgeInsets.only(top: 4.0),
                      child: Row(
                        children: [
                          SizedBox(
                            width: 24,
                            child: showCheckmark
                                ? Icon(
                                    Icons.check,
                                    color: checkmarkColor,
                                    size: 20,
                                  )
                                : null,
                          ),
                          SizedBox(width: 8),
                          Text(
                            optionText,
                            style: TextStyle(
                              color: textColor,
                              fontSize: 16,
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
