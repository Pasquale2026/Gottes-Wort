
import 'package:flutter/material.dart';
import 'bible_reader_page.dart';

class IsaakJakobStoryPage extends StatelessWidget {
  const IsaakJakobStoryPage({super.key});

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
                  Icons.nightlight_round,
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
                    'Isaak und Jakob – Gottes Weg mit einer Familie',
                    style: TextStyle(
                      color: textColor,
                      fontSize: 29,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 10),
                  const Text(
                    'Eine Geschichte über Familie, Entscheidungen, Vergebung und Gottes Treue.',
                    style: TextStyle(
                      color: brown,
                      fontSize: 16,
                      height: 1.5,
                    ),
                  ),
                  const SizedBox(height: 25),

                  _section(
                    '1. Isaak und Rebekka',
                    'Isaak war der Sohn Abrahams. Er heiratete Rebekka. Lange Zeit bekamen die beiden keine Kinder. Isaak betete zu Gott, und Gott erhörte sein Gebet. Rebekka wurde schwanger und erwartete Zwillinge: Esau und Jakob.',
                  ),

                  _section(
                    '2. Zwei Brüder und ein schwieriger Konflikt',
                    'Esau war der ältere Bruder und Jakob der jüngere. Eines Tages kam Esau erschöpft von der Jagd zurück. Jakob gab ihm ein Linsengericht, verlangte dafür aber das Recht des Erstgeborenen. Esau stimmte zu. Später half Rebekka Jakob dabei, seinen Vater Isaak zu täuschen und den besonderen Segen zu erhalten, der eigentlich für Esau gedacht war. Esau wurde sehr wütend und Jakob musste fliehen.',
                  ),

                  _section(
                    '3. Jakobs Traum von der Himmelsleiter',
                    'Auf seiner Reise legte sich Jakob eines Nachts schlafen. Im Traum sah er eine Leiter, die von der Erde bis zum Himmel reichte. Engel Gottes stiegen auf ihr hinauf und hinunter. Gott sprach zu Jakob und versprach ihm, ihn zu begleiten und seine Nachkommen zu segnen.',
                  ),

                  _section(
                    '4. Jakob kehrt zurück',
                    'Viele Jahre später machte sich Jakob mit seiner Familie und seinem Besitz auf den Rückweg. Er hatte Angst davor, seinem Bruder Esau wieder zu begegnen. Doch Esau lief ihm entgegen, umarmte ihn und küsste ihn. Die Brüder versöhnten sich. Aus ihrem Streit wurde ein neuer Anfang.',
                  ),

                  _section(
                    '5. Jakob bekommt einen neuen Namen',
                    'In der Nacht rang Jakob mit einem geheimnisvollen Mann. Nach diesem besonderen Ereignis erhielt er einen neuen Namen: Israel. Dieser Name wurde später auch zum Namen des Volkes Gottes. Jakob erkannte, dass sein Leben von Gott begleitet wurde.',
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
                          'Auch in schwierigen Familienverhältnissen und nach falschen Entscheidungen lässt Gott Menschen nicht allein. Jakob musste lernen, Verantwortung zu übernehmen. Die Versöhnung mit Esau zeigt uns, wie wertvoll Vergebung und ein neuer Anfang sind. Gott blieb Jakob treu und begleitete ihn auf seinem Weg.',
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
                              chapter: 24,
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
