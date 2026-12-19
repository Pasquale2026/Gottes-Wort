import 'dart:math';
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

  final List<Map<String, dynamic>> allQuestions = [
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

    {
      'question': 'Wer führte das Volk Israel aus Ägypten?',
      'answers': ['David', 'Mose', 'Salomo', 'Elia'],
      'correct': 1,
    },
    {
      'question': 'Wie hieß der Bruder von Mose?',
      'answers': ['Aaron', 'Josua', 'Samuel', 'Jakob'],
      'correct': 0,
    },
    {
      'question': 'Welches Meer teilte sich vor den Israeliten?',
      'answers': ['Totes Meer', 'Rotes Meer', 'Mittelmeer', 'Galiläisches Meer'],
      'correct': 1,
    },
    {
      'question': 'Wie viele Gebote erhielt Mose?',
      'answers': ['5', '7', '10', '12'],
      'correct': 2,
    },
    {
      'question': 'Wer besiegte den Riesen Goliath?',
      'answers': ['Saul', 'David', 'Jonathan', 'Salomo'],
      'correct': 1,
    },
    {
      'question': 'Welches Instrument spielte David?',
      'answers': ['Harfe', 'Trompete', 'Flöte', 'Trommel'],
      'correct': 0,
    },
    {
      'question': 'Wer war für seine große Weisheit bekannt?',
      'answers': ['Saul', 'Salomo', 'Gideon', 'Simson'],
      'correct': 1,
    },
    {
      'question': 'Wer wurde von einem großen Fisch verschluckt?',
      'answers': ['Daniel', 'Jona', 'Elia', 'Petrus'],
      'correct': 1,
    },
    {
      'question': 'Wer wurde in eine Löwengrube geworfen?',
      'answers': ['Josef', 'Daniel', 'Mose', 'Jeremia'],
      'correct': 1,
    },
    {
      'question': 'Wer war die Mutter von Jesus?',
      'answers': ['Marta', 'Maria', 'Elisabeth', 'Sara'],
      'correct': 1,
    },
    {
      'question': 'Wo wurde Jesus geboren?',
      'answers': ['Nazareth', 'Jerusalem', 'Bethlehem', 'Jericho'],
      'correct': 2,
    },
    {
      'question': 'Wie hieß der Mann, der Jesus taufte?',
      'answers': ['Johannes der Täufer', 'Petrus', 'Paulus', 'Andreas'],
      'correct': 0,
    },
    {
      'question': 'Wie viele Jünger hatte Jesus?',
      'answers': ['7', '10', '12', '40'],
      'correct': 2,
    },
    {
      'question': 'Was verwandelte Jesus bei einer Hochzeit in Wein?',
      'answers': ['Milch', 'Wasser', 'Öl', 'Traubensaft'],
      'correct': 1,
    },
    {
      'question': 'Mit wie vielen Broten und Fischen speiste Jesus die 5000?',
      'answers': ['5 Brote und 2 Fische', '2 Brote und 5 Fische', '7 Brote und 7 Fische', '10 Brote und 1 Fisch'],
      'correct': 0,
    },
    {
      'question': 'Wer verleugnete Jesus dreimal?',
      'answers': ['Johannes', 'Petrus', 'Judas', 'Thomas'],
      'correct': 1,
    },
    {
      'question': 'Wer verriet Jesus?',
      'answers': ['Andreas', 'Judas Iskariot', 'Jakobus', 'Philippus'],
      'correct': 1,
    },
    {
      'question': 'Wie hieß der Zöllner, der auf einen Baum kletterte, um Jesus zu sehen?',
      'answers': ['Zachäus', 'Nikodemus', 'Bartimäus', 'Lazarus'],
      'correct': 0,
    },
    {
      'question': 'Wen erweckte Jesus von den Toten?',
      'answers': ['Lazarus', 'Mose', 'Stephanus', 'Johannes'],
      'correct': 0,
    },
    {
      'question': 'An welchem Tag ist Jesus auferstanden?',
      'answers': ['Am ersten Tag der Woche', 'Am dritten Tag nach seiner Kreuzigung', 'Am siebten Tag', 'Nach vierzig Tagen'],
      'correct': 1,
    },
    {
      'question': 'Wie hieß der Apostel, der zunächst Saulus genannt wurde?',
      'answers': ['Petrus', 'Paulus', 'Thomas', 'Matthäus'],
      'correct': 1,
    },
    {
      'question': 'Auf welcher Insel strandete Paulus nach einem Schiffbruch?',
      'answers': ['Kreta', 'Zypern', 'Malta', 'Patmos'],
      'correct': 2,
    },
    {
      'question': 'Wer war der erste König Israels?',
      'answers': ['David', 'Saul', 'Salomo', 'Hiskia'],
      'correct': 1,
    },
    {
      'question': 'Wie hieß die Schwester von Mose?',
      'answers': ['Mirjam', 'Debora', 'Rut', 'Abigail'],
      'correct': 0,
    },
    {
      'question': 'Wer führte das Volk Israel nach Mose ins verheißene Land?',
      'answers': ['Aaron', 'Josua', 'Kaleb', 'Samuel'],
      'correct': 1,
    },
    {
      'question': 'Welche Stadt fiel nach dem Blasen der Hörner und dem Rufen des Volkes?',
      'answers': ['Jericho', 'Bethlehem', 'Nazareth', 'Damaskus'],
      'correct': 0,
    },
    {
      'question': 'Wer war die Schwiegermutter von Rut?',
      'answers': ['Rahel', 'Naomi', 'Lea', 'Debora'],
      'correct': 1,
    },
    {
      'question': 'Welcher Prophet forderte die Propheten des Baal heraus?',
      'answers': ['Jesaja', 'Elia', 'Jona', 'Hesekiel'],
      'correct': 1,
    },
    {
      'question': 'Wie hieß der Bruder von Petrus?',
      'answers': ['Andreas', 'Johannes', 'Jakobus', 'Philippus'],
      'correct': 0,
    },
    {
      'question': 'Wer schrieb viele Briefe im Neuen Testament?',
      'answers': ['Paulus', 'Pontius Pilatus', 'Herodes', 'Zachäus'],
      'correct': 0,
    },
  ];

  late final List<Map<String, dynamic>> questions;

  @override
  void initState() {
    super.initState();

    final today = DateTime.now();
    final seed = today.year * 10000 + today.month * 100 + today.day;

    final dailyQuestions = List<Map<String, dynamic>>.from(allQuestions);
    dailyQuestions.shuffle(Random(seed));

    questions = dailyQuestions.take(10).toList();
  }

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
