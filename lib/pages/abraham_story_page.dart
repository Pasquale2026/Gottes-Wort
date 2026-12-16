
import 'package:flutter/material.dart';
import 'bible_reader_page.dart';

class AbrahamStoryPage extends StatelessWidget {
  const AbrahamStoryPage({super.key});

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
                  Icons.landscape_rounded,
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
                    'Abraham – Gottes Ruf und sein Versprechen',
                    style: TextStyle(
                      color: textColor,
                      fontSize: 29,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 10),
                  const Text(
                    'Eine Geschichte über Vertrauen, Mut und den Glauben an Gottes Versprechen.',
                    style: TextStyle(
                      color: brown,
                      fontSize: 16,
                      height: 1.5,
                    ),
                  ),
                  const SizedBox(height: 25),

                  _section(
                    '1. Gott ruft Abraham',
                    'Abraham lebte zunächst in seiner Heimat. Eines Tages sprach Gott zu ihm und forderte ihn auf, sein Land, seine Verwandtschaft und sein Vaterhaus zu verlassen. Gott wollte ihm ein neues Land zeigen und einen besonderen Weg mit ihm gehen.',
                  ),
                  _section(
                    '2. Abraham vertraut Gott',
                    'Abraham wusste nicht genau, wohin ihn seine Reise führen würde. Trotzdem vertraute er Gott und machte sich mit seiner Frau Sara und seiner Familie auf den Weg. Er zeigte damit großen Mut und Glauben.',
                  ),
                  _section(
                    '3. Gottes großes Versprechen',
                    'Gott versprach Abraham, ihn zu segnen und aus ihm ein großes Volk entstehen zu lassen. Seine Nachkommen sollten so zahlreich werden wie die Sterne am Himmel. Obwohl Abraham und Sara schon alt waren, hielt Abraham an Gottes Versprechen fest.',
                  ),
                  _section(
                    '4. Isaak wird geboren',
                    'Nach langer Zeit erfüllte Gott sein Versprechen. Abraham und Sara bekamen einen Sohn, den sie Isaak nannten. Für Abraham und Sara war dieses Kind ein großes Geschenk und ein Zeichen dafür, dass Gott sein Wort hält.',
                  ),
                  _section(
                    '5. Abrahams Glaube wird geprüft',
                    'Später wurde Abrahams Vertrauen auf eine schwere Probe gestellt. Gott prüfte seinen Glauben. Abraham war bereit, Gott zu gehorchen. Doch Gott hielt ihn zurück und sorgte selbst für ein Opfertier. So zeigte sich, dass Gott für Abraham sorgte.',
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
                          'Abraham erinnert uns daran, Gott auch dann zu vertrauen, wenn wir den ganzen Weg noch nicht kennen. Gottes Versprechen brauchen manchmal Geduld. Wir dürfen Hoffnung haben und darauf vertrauen, dass Gott uns begleitet.',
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
                              chapter: 12,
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
