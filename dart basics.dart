import 'dart:io';

abstract class Question {
  String text;
  String correctAnswer;

  Question(this.text, this.correctAnswer);

  bool checkAnswer(String userAnswer);
}

class TrueFalseQuestion extends Question {
  TrueFalseQuestion(String text, String correctAnswer)
    : super(text, correctAnswer.toLowerCase());

  @override
  bool checkAnswer(String userAnswer) {
    return userAnswer.toLowerCase() == correctAnswer;
  }
}

class MultipleChoiceQuestion extends Question {
  List<String> options;

  MultipleChoiceQuestion(String text, String correctAnswer, this.options)
    : super(text, correctAnswer.toUpperCase());

  @override
  bool checkAnswer(String userAnswer) {
    return userAnswer.toUpperCase() == correctAnswer;
  }
}

class Quiz {
  List<Question> questions = [];
  int score = 0;

  void addQuestion(Question question) {
    questions.add(question);
  }

  void startQuiz() {
    for (var question in questions) {
      print('\n${question.text}');

      if (question is MultipleChoiceQuestion) {
        for (int i = 0; i < question.options.length; i++) {
          print('${String.fromCharCode(65 + i)}) ${question.options[i]}');
        }
      }

      stdout.write('Your answer: ');
      String? answer = stdin.readLineSync();

      if (answer != null && question.checkAnswer(answer)) {
        print('Correct!');
        score++;
      } else {
        print('Wrong! Correct answer: ${question.correctAnswer}');
      }
    }

    print('\nYour final score: $score / ${questions.length}');
  }
}

void main() {
  Quiz quiz = Quiz();

  quiz.addQuestion(TrueFalseQuestion('The earth is flat.', 'false'));
  quiz.addQuestion(TrueFalseQuestion('Water freezes at 0°C.', 'true'));

  quiz.addQuestion(
    MultipleChoiceQuestion('What is the capital of Egypt?', 'A', [
      'Cairo',
      'Alexandria',
      'Giza',
      'Luxor',
    ]),
  );

  quiz.addQuestion(
    MultipleChoiceQuestion('Which planet is known as the Red Planet?', 'B', [
      'Earth',
      'Mars',
      'Venus',
      'Jupiter',
    ]),
  );

  quiz.startQuiz();
}
