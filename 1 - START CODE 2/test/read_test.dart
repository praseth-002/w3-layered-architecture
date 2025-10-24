import '../lib/domain/quiz.dart';
import '../lib/data/quiz_file_provider.dart';

void main() {
  final repo = QuizRepo('../lib/data/quiz.json');
  final quiz = repo.readQuiz();
 
  print('Quiz ID: ${quiz.id}');
  print('Questions:');
  for (var q in quiz.questions) {
    print('- ${q.title} (${q.score} points)');
    print('  Choices: ${q.choices}');
  }

  // print('\nPlayers:');
  // for (var p in quiz.players) {
  //   print('- ${p.name}');
  //   for (var a in p.answers) {
  //     print('  Answered ${a.answerChoice} for question ID ${a.questionId}');
  //   }
  // }
}
