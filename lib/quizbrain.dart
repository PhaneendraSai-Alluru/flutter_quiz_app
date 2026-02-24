import 'questions.dart';

class Quizbrain {

  int _questionNo = 0;

  List<Questions> _questionBank = [
    Questions(q:'Is Andhra Pradesh the first Indian state to be formed on a purely linguistic basis?', a: true),
    Questions(q: 'Did the Satavahana capital Dhanyakataka (Amaravati) become the most prosperous city in India during the 2nd century CE?', a: false),
    Questions(q: 'Was the Andhra region home to humans from over 240,000 years ago?', a: true),
  ];


  void nextQuestion(){
    if(_questionNo < _questionBank.length - 1){
      _questionNo++;
    }
  }


  String getQuestionText(){
    return _questionBank[_questionNo].questionText;
  }

  bool getCorrectAnswer(){
    return _questionBank[_questionNo].questionAnswer;
  }
}