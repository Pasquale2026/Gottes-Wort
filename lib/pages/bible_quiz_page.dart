import 'package:flutter/material.dart';

class BibleQuizPage extends StatefulWidget {
  const BibleQuizPage({super.key});

  @override
  State<BibleQuizPage> createState() => _BibleQuizPageState();
}

class _BibleQuizPageState extends State<BibleQuizPage> {
  static const gold = Color(0xFFB28B49);
  static const beige = Color(0xFFF5EFE3);
  static const brown = Color(0xFF79694F);
  static const dark = Color(0xFF3D3529);

  final List<Map<String, dynamic>> questions = [
    {
      'question': 'Wie hieß der erste Mensch?',
      'answers': ['Noah', 'Adam', 'Abraham', 'Mose'],
      'correct': 1,
    },
    {
      'question': 'Wie hieß die Frau von Adam?',
      'answers': ['Sara', 'Rebekka', 'Eva', 'Maria'],
      'correct': 2,
    },
    {
      'question': 'Wer baute eine große Arche?',
      'answers': ['Josef', 'David', 'Noah', 'Jakob'],
      'correct': 2,
    },
    {
      'question': 'Wie viele Tage und Nächte regnete es?',
      'answers': ['7', '12', '30', '40'],
      'correct': 3,
    },
    {
      'question': 'Wen rief Gott dazu auf, seine Heimat zu verlassen?',
      'answers': ['Abraham', 'Mose', 'Josef', 'Isaak'],
      'correct': 0,
    },
    {
      'question': 'Wie hieß die Frau von Abraham?',
      'answers': ['Eva', 'Sara', 'Rahel', 'Lea'],
      'correct': 1,
    },
    {
      'question': 'Wie hieß der Sohn von Abraham und Sara?',
      'answers': ['Jakob', 'Josef', 'Isaak', 'Benjamin'],
      'correct': 2,
    },
    {
      'question': 'Wie viele Söhne hatte Jakob?',
      'answers': ['5', '10', '12', '15'],
      'correct': 2,
    },
    {
      'question': 'Was bekam Josef von seinem Vater geschenkt?',
      'answers': [
        'Einen goldenen Ring',
        'Ein besonderes Gewand',
        'Ein Schwert',
        'Eine Krone',
      ],
      'correct': 1,
    },
    {
      'question': 'Wohin wurde Josef von seinen Brüdern verkauft?',
      'answers': ['Ägypten', 'Rom', 'Babylon', 'Jerusalem'],
      'correct': 0,
    },
  ];

  int currentQuestion = 0;
  int score = 0;
  int? selectedAnswer;
  bool answered = false;

  void selectAnswer(int index) {
    if (answered) return;

    setState(() {
      selectedAnswer = index;
      answered = true;

      if (index == questions[currentQuestion]['correct']) {
        score++;
      }
    });
  }

  void nextQuestion() {
    if (currentQuestion < questions.length - 1) {
      setState(() {
        currentQuestion++;
        selectedAnswer = null;
        answered = false;
      });
    } else {
      setState(() {
        currentQuestion++;
      });
    }
  }

  void restartQuiz() {
    setState(() {
      currentQuestion = 0;
      score = 0;
      selectedAnswer = null;
      answered = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    final finished = currentQuestion >= questions.length;

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Bibel-Quiz',
          style: TextStyle(
            color: dark,
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: beige,
        foregroundColor: gold,
        elevation: 0,
      ),
      body: finished ? buildResult() : buildQuestion(),
    );
  }

  Widget buildQuestion() {
    final question = questions[currentQuestion];
    final answers = question['answers'] as List<String>;
    final correct = question['correct'] as int;

    return Padding(
      padding: const EdgeInsets.all(22),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            'FRAGE ${currentQuestion + 1} VON ${questions.length}',
            style: const TextStyle(
              color: brown,
              fontWeight: FontWeight.bold,
              letterSpacing: 2,
            ),
          ),
          const SizedBox(height: 12),
          LinearProgressIndicator(
            value: (currentQuestion + 1) / questions.length,
            backgroundColor: const Color(0xFFE9DFC9),
            color: gold,
            minHeight: 7,
            borderRadius: BorderRadius.circular(10),
          ),
          const SizedBox(height: 35),
          const Icon(
            Icons.menu_book_rounded,
            color: gold,
            size: 48,
          ),
          const SizedBox(height: 25),
          Text(
            question['question'] as String,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 23,
              fontWeight: FontWeight.bold,
              color: dark,
              height: 1.4,
            ),
          ),
          const SizedBox(height: 30),
          ...List.generate(answers.length, (index) {
            final isCorrect = index == correct;
            final isSelected = index == selectedAnswer;

            Color background = const Color(0xFFFFFCF6);
            Color border = const Color(0xFFE9DFC9);

            if (answered && isCorrect) {
              background = const Color(0xFFE2EEDC);
              border = Colors.green;
            } else if (answered && isSelected) {
              background = const Color(0xFFF5DFD9);
              border = Colors.redAccent;
            }

            return Container(
              margin: const EdgeInsets.only(bottom: 12),
              child: InkWell(
                onTap: () => selectAnswer(index),
                borderRadius: BorderRadius.circular(16),
                child: Container(
                  padding: const EdgeInsets.all(17),
                  decoration: BoxDecoration(
                    color: background,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: border),
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: Text(
                          answers[index],
                          style: const TextStyle(
                            color: dark,
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                      if (answered && isCorrect)
                        const Icon(Icons.check_circle, color: Colors.green),
                      if (answered && isSelected && !isCorrect)
                        const Icon(Icons.cancel, color: Colors.redAccent),
                    ],
                  ),
                ),
              ),
            );
          }),
          const Spacer(),
          if (answered) ...[
            Text(
              selectedAnswer == correct
                  ? 'Richtig! Sehr gut! 🙏'
                  : 'Leider falsch. Die richtige Antwort ist: ${answers[correct]}',
              textAlign: TextAlign.center,
              style: const TextStyle(
                color: dark,
                fontWeight: FontWeight.bold,
                fontSize: 15,
              ),
            ),
            const SizedBox(height: 15),
            SizedBox(
              height: 54,
              child: ElevatedButton(
                onPressed: nextQuestion,
                style: ElevatedButton.styleFrom(
                  backgroundColor: gold,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                ),
                child: Text(
                  currentQuestion == questions.length - 1
                      ? 'ERGEBNIS ANZEIGEN'
                      : 'NÄCHSTE FRAGE',
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget buildResult() {
    final percentage = (score / questions.length * 100).round();

    String message;
    if (score >= 9) {
      message = 'Hervorragend! Du kennst dich sehr gut aus! 🙏';
    } else if (score >= 7) {
      message = 'Sehr gut! Du hast viel gewusst!';
    } else if (score >= 5) {
      message = 'Gut gemacht! Übung macht den Meister!';
    } else {
      message = 'Bleib neugierig und entdecke Gottes Wort!';
    }

    return Center(
      child: Padding(
        padding: const EdgeInsets.all(28),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(
              Icons.emoji_events_rounded,
              color: gold,
              size: 85,
            ),
            const SizedBox(height: 25),
            const Text(
              'QUIZ ABGESCHLOSSEN',
              style: TextStyle(
                color: brown,
                fontWeight: FontWeight.bold,
                letterSpacing: 2,
              ),
            ),
            const SizedBox(height: 20),
            Text(
              '$score von ${questions.length} Punkten',
              style: const TextStyle(
                color: dark,
                fontSize: 30,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              '$percentage % richtig',
              style: const TextStyle(
                color: gold,
                fontSize: 21,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 20),
            Text(
              message,
              textAlign: TextAlign.center,
              style: const TextStyle(
                color: brown,
                fontSize: 17,
                height: 1.5,
              ),
            ),
            const SizedBox(height: 35),
            SizedBox(
              width: double.infinity,
              height: 55,
              child: ElevatedButton(
                onPressed: restartQuiz,
                style: ElevatedButton.styleFrom(
                  backgroundColor: gold,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                ),
                child: const Text(
                  'NOCH EINMAL SPIELEN',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
