import 'questions.dart';


class AppBrain{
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
  ];
  void nextQuestion(){
if(_questionNumber < _questionGroup.length-1){

_questionNumber++;
}
  }
  String getQuestionText(){
    return _questionGroup[_questionNumber].questionText;
  }
String getQuestionImage(){
    return _questionGroup[_questionNumber].questionImage;
  }
bool getQuestionAnswer(){
    return _questionGroup[_questionNumber].questionAnswers;
  }
 bool isFinished(){
if(_questionNumber>=_questionGroup.length-1){
  return true;
}else{
  return false;
}

 }
void reset(){
  _questionNumber=0;
}
}