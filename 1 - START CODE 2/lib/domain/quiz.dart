class Question{
  final String title;
  final List<String> choices;
  final String goodChoice;
  final int score;

  Question({required this.title, required this.choices, required this.goodChoice, required this.score});
}

class Answer{
  final Question question;
  final String answerChoice;
  
  Answer({required this.question, required this.answerChoice});

  List isGood(){
    return [this.answerChoice == question.goodChoice, question.score];
  }
}

class Quiz{
  List<Question> questions;
  List<Player> players = [];

  Quiz({required this.questions});

  void addPlayers(String name) {
    this.players.add(Player(name));
  }
}

class Player {
  final String name;
  List<Answer> answers = [];
  double scorePercent = 0;
  double scorePoint = 0;

  Player(this.name);

  void addAnswer(Answer asnwer) {
     this.answers.add(asnwer);
  }

  double getScoreInPercentage(){
    double totalSCore = 0;
    double fullScore = 0;
    for(Answer answer in answers){
      if (answer.isGood()[0]) {
        totalSCore += answer.isGood()[1];
      }
      fullScore += answer.isGood()[1];
    }
    this.scorePercent = double.parse(((totalSCore / fullScore) * 100).toStringAsFixed(2));
    return this.scorePercent;
  }

  double getScore(){
    double totalSCore = 0;
    for(Answer answer in answers){
      if (answer.isGood()[0]) {
        totalSCore += answer.isGood()[1];
      }
    }
    this.scorePoint = double.parse((totalSCore).toStringAsFixed(2));
    return scorePoint;
  }

  @override
  String toString() {
    return this.name;
  }
}