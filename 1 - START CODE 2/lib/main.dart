import '../domain/quiz.dart';
import '../data/quiz_file_provider.dart';
import '../ui/quiz_console.dart';

void main() {
  final repo = QuizRepo('data/question.json');
  final quiz = repo.readQuestion();

  QuizConsole console = QuizConsole(quiz: quiz);
  console.startQuiz();
  repo.saveAnswer(quiz, 'data/saved.json');
}