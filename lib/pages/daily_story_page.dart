
import 'package:flutter/material.dart';
import 'bible_reader_page.dart';

class DailyStoryPage extends StatelessWidget {
  const DailyStoryPage({super.key});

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
            Image.network(
              'https://images.unsplash.com/photo-1500530855697-b586d89ba3ee',
              height: 220,
              width: double.infinity,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) {
                return Container(
                  height: 220,
                  color: const Color(0xFFE9DFC9),
                  child: const Center(
                    child: Icon(Icons.auto_stories,
                        size: 65, color: gold),
                  ),
                );
              },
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
                    'Noah und die große Arche',
                    style: TextStyle(
                      color: textColor,
                      fontSize: 29,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 10),
                  const Text(
                    'Eine Geschichte über Vertrauen, Geduld und Gottes Versprechen.',
                    style: TextStyle(
                      color: brown,
                      fontSize: 16,
                      height: 1.5,
                    ),
                  ),
                  const SizedBox(height: 25),

                  _section(
                    '1. Noah vertraut Gott',
                    'Die Menschen auf der Erde hatten sich immer weiter von Gott entfernt. Doch Noah war anders. Er vertraute Gott und wollte seinen Weg gehen. Gott sah Noahs Glauben und sprach zu ihm.',
                  ),

                  _section(
                    '2. Der Bau der Arche',
                    'Gott sagte Noah, dass eine große Flut kommen würde. Er gab ihm den Auftrag, ein großes Schiff zu bauen: die Arche. Noah sollte darin seine Familie und Tiere in Sicherheit bringen. Obwohl der Auftrag riesig war, vertraute Noah Gott und begann mit der Arbeit.',
                  ),

                  _section(
                    '3. Die große Flut',
                    'Als die Arche fertig war, gingen Noah, seine Familie und die Tiere hinein. Dann begann es zu regnen. Das Wasser stieg immer weiter, bis das Land überflutet war. In der Arche waren Noah und alle, die bei ihm waren, geschützt.',
                  ),

                  _section(
                    '4. Gottes Versprechen',
                    'Nach langer Zeit ging das Wasser zurück. Noah konnte die Arche verlassen. Er dankte Gott. Danach setzte Gott einen Regenbogen an den Himmel. Er sollte ein Zeichen seines Versprechens sein: Gott würde die Erde nie wieder durch eine solche Flut zerstören.',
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
                          'Auch wenn wir nicht immer verstehen, warum etwas geschieht, dürfen wir Gott vertrauen. Noah zeigt uns, dass Glaube bedeutet, auch dann auf Gott zu hören, wenn der Weg schwierig erscheint.',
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
                              chapter: 6,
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
