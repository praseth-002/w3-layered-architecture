import '../domain/quiz.dart';
import 'dart:io';
import 'dart:convert';

class QuizRepo{
  final String filePath;

  QuizRepo(this.filePath);

  Quiz readQuestion() {
    final file = File(filePath);
    final content = file.readAsStringSync();
    final data = jsonDecode(content) as Map<String, dynamic>;

    var questionsJson = data['questions'] as List;
    List<Question> questions = questionsJson.map((q) {
      return Question(
        id: q['id'],
        title: q['title'],
        choices: List<String>.from(q['choices']),
        goodChoice: q['goodChoice'],
        score: q['score'],
      );
    }).toList();

    return Quiz(
      id: data['id'],
      questions: questions,
    );
  }

    void saveAnswer(Quiz quiz, String filePath) {
      final file = File(filePath);
      final content = jsonEncode(quiz.toJson());
      file.writeAsStringSync(content);
    }
}

// class QuizRepo {
//   final String filePath;

//   QuizRepo(this.filePath);

//   Quiz readQuiz() {
//     final file = File(filePath);
//     final content = file.readAsStringSync();
//     final data = jsonDecode(content) as Map<String, dynamic>;

//     var questionsJson = data['questions'] as List;
//     List<Question> questions = questionsJson.map((q) {
//       return Question(
//         id: q['id'],
//         title: q['title'],
//         choices: List<String>.from(q['choices']),
//         goodChoice: q['goodChoice'],
//         score: q['score'],
//       );
//     }).toList();

//     var playersJson = data['players'] as List;
//     List<Player> players = playersJson.map((p) {
//       Player player = Player(
//         id: p['id'],
//         name: p['name'],
//       );
//       var answersJson = p['answers'] as List;
//       player.answers = answersJson.map((a) {
//         return Answer(
//           id: a['id'],
//           questionId: a['questionId'],
//           answerChoice: a['answerChoice'],
//         );
//       }).toList();
//       return player;
//     }).toList();

//     Quiz quiz = Quiz(
//       id: data['id'],
//       questions: questions,
//     );
//     quiz.players = players;
//     return quiz;
//   }

//   void writeQuiz(Quiz quiz, String filePath) {
//     final file = File(filePath);
//     final content = jsonEncode(quiz.toJson());
//     file.writeAsStringSync(content);
//   }
// }

