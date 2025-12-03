import 'package:quizapp/model/quiz_model.dart';

class QuizMockRepository {
  Quiz loadQuiz() {
    final questions = [
      Question(
        title: "The best program language?",
        multipleChoices: ["Flutter", "Java"],
        answerChoice: 0,
      ),
      Question(
        title: "What is 2 + 2?",
        multipleChoices: ["3", "4", "5", "6"],
        answerChoice: 1,
      ),
    ];

    return Quiz(questions: questions);
  }
}
