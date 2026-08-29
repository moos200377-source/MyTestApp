import 'questions.dart';

class AppBrain {
  int _questionNumber = 0;

  final List<Question> _questionGroup = [
    Question(
      questionImage: 'images/image 1.png',
      questionText: "Does the boy have a pencil?",
      questionAnswers: true,
    ),
    Question(
      questionImage: 'images/image 2.png',
      questionText: "Is the boy drawing?",
      questionAnswers: true,
    ),
    Question(
      questionImage: 'images/image 3.png',
      questionText: "Is he playing football?",
      questionAnswers: false,
    ),
    Question(
      questionImage: 'images/image 4.png',
      questionText: "Are they reading books?",
      questionAnswers: true,
    ),
    Question(
      questionImage: 'images/image 5.png',
      questionText: " ",
      questionAnswers: true,
    ),
    Question(
      questionImage: 'images/image 6.png',
      questionText: " ",
      questionAnswers: false,
    ),
    Question(
      questionImage: 'images/image 7.png',
      questionText: " ",
      questionAnswers: true,
    ),
    Question(
      questionImage: 'images/image 8.png',
      questionText: " ",
      questionAnswers: false,
    ),
    Question(
      questionImage: 'images/image 9.png',
      questionText: " ",
      questionAnswers: true,
    ),
    Question(
      questionImage: 'images/image 10.png',
      questionText: " ",
      questionAnswers: true,
    ),
  ];
  void nextQuestion() {
    _questionNumber++;
  }

  String getQuestionText() {
    return _questionGroup[_questionNumber].questionText;
  }

  String getQuestionImage() {
    return _questionGroup[_questionNumber].questionImage;
  }

  bool getQuestionAnswer() {
    return _questionGroup[_questionNumber].questionAnswers;
  }

  bool isFinished() {
    return _questionNumber >= _questionGroup.length;
  }

  void reset() {
    _questionNumber = 0;
  }

  int get totalQuestions => _questionGroup.length;
}
