

import 'package:my_first_project/domain/quiz.dart';
import 'package:test/test.dart';

void main() {
  Question q1 = Question(
      title: "1+1", choices: ['1', '2', '3'], goodChoice: '2', score: 25);
  Question q2 = Question(
      title: "1+9", choices: ['10', '20', '30'], goodChoice: '10', score: 50);

  test('total score 100%', () {
    Quiz qz1 = Quiz(questions: [q1, q2]);
    qz1.addPlayers("Alice");

    Player player = qz1.players.first;
    player.addAnswer(Answer(question: q1, answerChoice: '2'));
    player.addAnswer(Answer(question: q2, answerChoice: '10'));

    expect(player.getScoreInPercentage(), equals(100));
    expect(player.getScore(), equals(75));
  });

  test('total score 50%', () {
    Quiz qz1 = Quiz(questions: [q1, q2]);
    qz1.addPlayers("Bob");

    Player player = qz1.players.first;
    player.addAnswer(Answer(question: q1, answerChoice: '1'));
    player.addAnswer(Answer(question: q2, answerChoice: '10'));

    expect(player.getScoreInPercentage(), equals(66.67));
    expect(player.getScore(), equals(50));
  });

  test('total score 0%', () {
    Quiz qz1 = Quiz(questions: [q1, q2]);
    qz1.addPlayers("Charlie");

    Player player = qz1.players.first;
    player.addAnswer(Answer(question: q1, answerChoice: '3'));
    player.addAnswer(Answer(question: q2, answerChoice: '20'));

    expect(player.getScoreInPercentage(), equals(0));
    expect(player.getScore(), equals(0));
  });
}
