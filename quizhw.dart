class Quiz {
  List<Question> questions;
  List<Answer> answers = [];

  Quiz(this.questions);
  void addAnswer(Answer answer) {
    answers.add(answer);
  }

  int getScore() {
    int totalScore = 0;
    for (var answer in answers) {
      if (answer.isGoodAnswer() == true) {
        totalScore++;
      }
    }
    return totalScore;
  }
}

class Question {
  String title;
  List<String> choices;
  String goodChoice;

  Question(this.title, this.choices, this.goodChoice);
}

class Answer {
  Question question;
  String answerChoice;

  Answer(this.question, this.answerChoice);

  bool isGoodAnswer() {
    if (answerChoice == question.goodChoice) {
      return true;
    } else {
      return false;
    }
  }
}

void main()  {
  Question q1 = Question("What is 9 + 10?", ["21", "20", "19", "18"], "19");
  Question q2 = Question("What is the meaning of life?", ["life","lifee", "lifeee", "lifeeee"], "life");

  Quiz qz1 = Quiz([q1, q2]);

  // Answer a1 = Answer(q1, "19");
  // Answer a2 = Answer(q2, "life");
  Answer a1 = Answer(q1, "21");
  Answer a2 = Answer(q2, "lifeeee");

  qz1.addAnswer(a1);
  qz1.addAnswer(a2);

  print(qz1.getScore());
}