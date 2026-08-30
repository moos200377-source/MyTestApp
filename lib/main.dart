import 'package:flutter/material.dart';

import 'app_brain.dart';
import 'result_page.dart';

void main() {
  runApp(const TestApp());
}

class TestApp extends StatelessWidget {
  const TestApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        backgroundColor: Colors.blue,
        appBar: AppBar(
          backgroundColor: Colors.green,
          centerTitle: true,
          title: const Text(
            "اختبار ذكاء",
            style: TextStyle(fontSize: 45.5, fontWeight: FontWeight.bold),
          ),
        ),
        body: const Padding(padding: EdgeInsets.all(15.0), child: TestPage()),
      ),
    );
  }
}

class TestPage extends StatefulWidget {
  const TestPage({super.key});
  @override
  State<TestPage> createState() => TestPageState();
}

class TestPageState extends State<TestPage> {
  final AppBrain appBrain = AppBrain();
  List<Widget> answerResult = [];
  int score = 0;
  void userAnswer(bool userAnswer) {
    bool correctAnswer = appBrain.getQuestionAnswer();
    setState(() {
      if (userAnswer == correctAnswer) {
        score++;
        debugPrint("Right Answer");
        answerResult.add(
          const Padding(
            padding: EdgeInsets.all(3.0),
            child: Icon(Icons.thumb_up, color: Colors.yellow, size: 20),
          ),
        );
      } else {
        debugPrint("Wrong Answer");
        answerResult.add(
          const Padding(
            padding: EdgeInsets.all(3.0),
            child: Icon(Icons.thumb_down, color: Colors.red, size: 20),
          ),
        );
      }
      // الانتقال للسؤال التالي
      appBrain.nextQuestion();
    });
  }

  @override
  Widget build(BuildContext context) {
    if (appBrain.isFinished()) {
      return ResultPage(score: score, totalQuestions: appBrain.totalQuestions);
    }
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(children: answerResult),
        Expanded(
          flex: 5,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Image.asset(appBrain.getQuestionImage()),
              const SizedBox(height: 20.5),
              Text(
                appBrain.getQuestionText(),
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 35.5,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
        Expanded(
          child: Padding(
            padding: const EdgeInsets.all(10.0),
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(backgroundColor: Colors.green),
              onPressed: () => userAnswer(true),
              child: const Text(
                "Yes",
                style: TextStyle(fontSize: 35.5, color: Colors.white),
              ),
            ),
          ),
        ),
        Expanded(
          child: Padding(
            padding: const EdgeInsets.all(10.0),
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
              onPressed: () => userAnswer(false),
              child: const Text(
                "No",
                style: TextStyle(fontSize: 35.5, color: Colors.white),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
