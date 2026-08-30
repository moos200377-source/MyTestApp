import 'package:flutter/material.dart';

class ResultPage extends StatelessWidget {
  final int score;
  final int totalQuestions;

  const ResultPage({
    super.key,
    required this.score,
    required this.totalQuestions,
  });

  @override
  Widget build(BuildContext context) {
    bool isGoodScore = score >= (totalQuestions / 2);
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Image.asset(
            isGoodScore ? 'images/image winner.png' : 'images/image loser.png',
            height: 200,
          ),
          const SizedBox(height: 20),
          Text(
            "خلصت! نتيجتك: $score من $totalQuestions",
            textAlign: TextAlign.center,
            style: const TextStyle(fontSize: 35, fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }
}