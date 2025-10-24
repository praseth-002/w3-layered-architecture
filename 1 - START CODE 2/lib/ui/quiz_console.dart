import 'dart:io';

import '../domain/quiz.dart';

class QuizConsole {
  Quiz quiz;

  QuizConsole({required this.quiz});

  void startQuiz() {
    stdout.write("How many players?\nAmount of players:");
    int? amount = int.parse(stdin.readLineSync()!);

    for(int i = 0; i < amount; i++) {
      stdout.write("Enter player name: ");
      String? playerName = stdin.readLineSync();
      quiz.addPlayers(playerName!);
    }
    for (var player in quiz.players) {  
      print('\n--- Welcome ${player.name} to the Quiz ---\n');

      for (var question in quiz.questions) {
        print('Question: ${question.title} - ${question.score} points');
        print('Choices: ${question.choices}');
        stdout.write('Your answer: ');
        String? userInput = stdin.readLineSync();

        // Check for null input
        if (userInput != null && userInput.isNotEmpty) {
          Answer answer = Answer(questionId: question.id, answerChoice: userInput);
          player.addAnswer(answer);
        } else {
          print('No answer entered. Skipping question.');
        }

        print('');
      }

      double scorePercent = player.getScoreInPercentage(quiz);
      double scorePoint = player.getScore(quiz);
      print('${player.name} score in percentage: $scorePercent % correct');
      print('${player.name} score in points: $scorePoint correct');
      print("--- --- --- --- ---\n");
    }
      for (var player in quiz.players) {
        print("Player: ${player.name.padRight(10)} Score: ${player.scorePoint}");
      }
      print("--- Quiz finished ---");
  }
}
 