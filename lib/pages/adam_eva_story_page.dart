import 'package:flutter/material.dart';
import 'bible_reader_page.dart';

class AdamEvaStoryPage extends StatelessWidget {
  const AdamEvaStoryPage({super.key});

  static const Color gold = Color(0xFFB89555);
  static const Color background = Color(0xFFFAF8F3);
  static const Color textColor = Color(0xFF332F29);
  static const Color brown = Color(0xFF79694F);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: background,
      appBar: AppBar(
        title: const Text('Geschichte des Tages'),
        backgroundColor: background,
        foregroundColor: textColor,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              height: 220,
              width: double.infinity,
              color: const Color(0xFFE9DFC9),
              child: const Center(
                child: Icon(
                  Icons.park_rounded,
                  size: 85,
                  color: gold,
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(22),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'GESCHICHTE DES TAGES',
                    style: TextStyle(
                      color: gold,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 2,
                      fontSize: 12,
                    ),
                  ),
                  const SizedBox(height: 12),
                  const Text(
                    'Adam und Eva – Der Garten Eden',
                    style: TextStyle(
                      color: textColor,
                      fontSize: 29,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 10),
                  const Text(
                    'Eine Geschichte über Gottes Liebe, Vertrauen und die Freiheit, Entscheidungen zu treffen.',
                    style: TextStyle(
                      color: brown,
                      fontSize: 16,
                      height: 1.5,
                    ),
                  ),
                  const SizedBox(height: 25),

                  _section(
                    '1. Gott erschafft den Menschen',
                    'Am Anfang erschuf Gott Himmel und Erde. Er formte Adam aus Erde und schenkte ihm das Leben. Gott setzte ihn in einen wunderschönen Garten, den Garten Eden. Dort gab es Bäume, Pflanzen und alles, was Adam zum Leben brauchte.',
                  ),

                  _section(
                    '2. Eva wird erschaffen',
                    'Gott sah, dass Adam nicht allein sein sollte. Deshalb erschuf er Eva als Gefährtin für ihn. Gemeinsam lebten sie im Garten Eden. Sie konnten die Schönheit der Schöpfung genießen und in Gemeinschaft mit Gott leben.',
                  ),

                  _section(
                    '3. Die Versuchung',
                    'Gott hatte Adam und Eva erlaubt, von den Früchten der Bäume im Garten zu essen. Nur von einem bestimmten Baum sollten sie nicht essen. Doch die Schlange verführte Eva dazu, Gottes Gebot infrage zu stellen. Eva aß von der Frucht und gab auch Adam davon.',
                  ),

                  _section(
                    '4. Die Folgen ihrer Entscheidung',
                    'Als Adam und Eva von der Frucht gegessen hatten, erkannten sie, dass sie etwas getan hatten, das gegen Gottes Willen war. Sie bekamen Angst und versteckten sich vor Gott. Ihre Entscheidung hatte Folgen: Sie mussten den Garten Eden verlassen.',
                  ),

                  const SizedBox(height: 20),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: const Color(0xFFE9DFC9),
                      borderRadius: BorderRadius.circular(18),
                    ),
                    child: const Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'WAS WIR DARAUS LERNEN',
                          style: TextStyle(
                            color: gold,
                            fontWeight: FontWeight.bold,
                            letterSpacing: 1.5,
                            fontSize: 12,
                          ),
                        ),
                        SizedBox(height: 12),
                        Text(
                          'Gott schenkt uns Freiheit, aber unsere Entscheidungen haben Folgen. Die Geschichte erinnert uns daran, Gott zu vertrauen und ehrlich zu unseren Fehlern zu stehen. Auch wenn wir Fehler machen, dürfen wir uns Gott wieder zuwenden.',
                          style: TextStyle(
                            color: textColor,
                            fontSize: 16,
                            height: 1.6,
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 25),
                  const Text(
                    'LIES DIE GESCHICHTE IN DER BIBEL',
                    style: TextStyle(
                      color: brown,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 1,
                      fontSize: 12,
                    ),
                  ),
                  const SizedBox(height: 12),

                  SizedBox(
                    width: double.infinity,
                    height: 55,
                    child: ElevatedButton.icon(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: gold,
                        foregroundColor: Colors.white,
                        elevation: 0,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(15),
                        ),
                      ),
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const BibleReaderPage(
                              bookId: 'GEN',
                              bookName: '1. Mose',
                              chapter: 2,
                            ),
                          ),
                        );
                      },
                      icon: const Icon(Icons.menu_book),
                      label: const Text(
                        'ORIGINALTEXT LESEN',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          letterSpacing: 1,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 25),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  static Widget _section(String title, String content) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 25),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              color: textColor,
              fontSize: 21,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 10),
          Text(
            content,
            style: const TextStyle(
              color: textColor,
              fontSize: 16,
              height: 1.7,
            ),
          ),
        ],
      ),
    );
  }
}
