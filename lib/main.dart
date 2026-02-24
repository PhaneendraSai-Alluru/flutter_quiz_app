import 'package:flutter/material.dart';
import 'questions.dart';
import 'quizbrain.dart';

Quizbrain quizBrain = Quizbrain();

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.blue,
          title: Center(
            child: Text(
              'Quiz',
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.white),
            ),
          ),
        ),
        body: SafeArea(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 10),
            child: quizApp(),
          ),
        ),
      ),
    );
  }
}

class quizApp extends StatefulWidget {
  const quizApp({super.key});

  @override
  State<quizApp> createState() => _quizAppState();
}

class _quizAppState extends State<quizApp> {
  List<Icon> scoreKeeper = [];





  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Expanded(
          flex: 5,
          child: Center(
            child: Text(
              quizBrain.getQuestionText(),
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 25, color: Colors.black),
            ),
          ),
        ),
        Expanded(
          child: Padding(
            padding: EdgeInsets.all(15),
            child: TextButton(
              style: TextButton.styleFrom(backgroundColor: Colors.green),
              onPressed: () {

                bool correctAnswer = quizBrain.getCorrectAnswer();
                if(correctAnswer == true){
                  print('Correct');
                }else {
                  print('Incorrect');
                }

                setState(() {
                  scoreKeeper.add(Icon(Icons.check, color: Colors.green));
                  print('Pressed Yes !!!');
                  quizBrain.nextQuestion();
                });
              },
              child: Text('Yes', style: TextStyle(color: Colors.white)),
            ),
          ),
        ),
        Expanded(
          child: Padding(
            padding: EdgeInsets.all(15),
            child: TextButton(
              style: TextButton.styleFrom(backgroundColor: Colors.red),
              onPressed: () {
                bool correctAnswer = quizBrain.getCorrectAnswer();
                if(correctAnswer == false){
                  print('Correct');
                }else {
                  print('Incorrect');
                }

                setState(() {
                  scoreKeeper.add(Icon(Icons.close, color: Colors.red,));
                  print('Pressed No !!!');
                  quizBrain.nextQuestion();
                });

              },
              child: Text('No', style: TextStyle(color: Colors.white)),
            ),
          ),
        ),
        Expanded(child: Row(children: scoreKeeper),)
      ],
    );
  }
}
