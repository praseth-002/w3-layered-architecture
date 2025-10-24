import 'package:uuid/uuid.dart';

var uuid = Uuid();

class Question {
  final String id;
  final String title;
  final List<String> choices;
  final String goodChoice;
  final int score;

  Question(
      {String? id, required this.title, required this.choices, required this.goodChoice, required this.score}) : id = id ?? uuid.v4();

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'choices': choices,
      'goodChoice': goodChoice,
      'score': score,
    };
  }
}

class Answer {
  final String id;
  final String questionId;
  final String answerChoice;

  Answer({String? id, required this.questionId, required this.answerChoice}) : id = id ?? uuid.v4();

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'questionId': questionId,
      'answerChoice': answerChoice,
    };
  }
}

class Quiz {
  final String id;
  List<Question> questions;
  List<Player> players = [];

  Quiz({String? id, required this.questions}): id = id ?? uuid.v4();

  void addPlayers(String name) {
    this.players.add(Player(name: name));
  }

  Question? getQuestionById(String id) {
    for (var question in questions) {
      if (question.id == id) {
        return question;
      }
    }
    return null;
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'questions': questions.map((q) => q.toJson()).toList(),
      'players': players.map((p) => p.toJson()).toList(),
    };
  }
}

class Player {
  final String id;
  final String name;
  List<Answer> answers = [];
  double scorePercent = 0;
  double scorePoint = 0;

  Player({String? id, required this.name}) : id = id ?? uuid.v4();

  void addAnswer(Answer asnwer) {
    this.answers.add(asnwer);
  }

  double getScoreInPercentage(Quiz quiz) {
    double totalScore = 0;
    double fullScore = 0;
    for (var answer in answers) {
      final question = quiz.getQuestionById(answer.questionId);
      if (question != null) {
        if (answer.answerChoice == question.goodChoice) {
          totalScore += question.score;
        }
        fullScore += question.score;
      }
    }
    if (fullScore == 0) {
      scorePercent = 0;
    } else {
      scorePercent = double.parse(((totalScore / fullScore) * 100).toStringAsFixed(2));
    }
    return scorePercent;
  }

  double getScore(Quiz quiz) {
    double totalScore = 0;
    for (var answer in answers) {
      final question = quiz.getQuestionById(answer.questionId);
      if (question != null && answer.answerChoice == question.goodChoice) {
        totalScore += question.score;
      }
    }
    scorePoint = double.parse(totalScore.toStringAsFixed(2));
    return scorePoint;
  }

  @override
  String toString() {
    return this.name;
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'answers': answers.map((a) => a.toJson()).toList(),
    };
  }
}
