import 'package:test/test.dart';
import '../lib/domain/quiz.dart';

void main() {
  group('Quiz Domain Tests', () {
    late Quiz quiz;
    late Question q1;
    late Question q2;

    setUp(() {
      q1 = Question(title: 'Capital of France?', choices: ['Paris', 'London', 'Rome'], goodChoice: 'Paris', score: 25);
      q2 = Question(title: '2 + 2 = ?', choices: ['2', '4', '5'], goodChoice: '4', score: 50);
      quiz = Quiz(questions: [q1, q2]);
    });

    test('Player can be added', () {
      quiz.addPlayers('Alice');
      expect(quiz.players.length, 1);
      expect(quiz.players[0].name, 'Alice');
      expect(quiz.players[0].id, isNotNull);
    });

    test('Answer scoring works', () {
      final player = Player(name: 'Bob');
      player.addAnswer(Answer(questionId: q1.id, answerChoice: 'Paris'));
      player.addAnswer(Answer(questionId: q2.id, answerChoice: '2'));
      quiz.players.add(player);

      expect(player.getScoreInPercentage(quiz), closeTo(33.33, 0.01));
      expect(player.getScore(quiz), 25);
    });

    test('getQuestionById returns correct question', () {
      expect(quiz.getQuestionById(q1.id), q1);
      expect(quiz.getQuestionById('nonexistent'), isNull);
    });

    test('All objects have unique IDs', () {
      final ids = [q1.id, q2.id];
      final player = Player(name: 'Charlie');
      player.addAnswer(Answer(questionId: q1.id, answerChoice: 'Paris'));
      ids.add(player.id);
      for (var ans in player.answers) {
        ids.add(ans.id);
      }

      final uniqueIds = ids.toSet();
      expect(uniqueIds.length, ids.length); // no duplicates
    });
  });
}
