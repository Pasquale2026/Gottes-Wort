
import 'package:flutter/material.dart';
import 'bible_reader_page.dart';

class JosefStoryPage extends StatelessWidget {
  const JosefStoryPage({super.key});

  static const Color gold = Color(0xFFB89555);
  static const Color background = Color(0xFFFAF8F3);
  static const Color textColor = Color(0xFF332F29);
  static const Color brown = Color(0xFF79694F);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: background,
      appBar: AppBar(
        title: const Text('Josef und seine Brüder'),
        backgroundColor: background,
        foregroundColor: textColor,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(22),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 35),
              decoration: BoxDecoration(
                color: const Color(0xFFF0E6D3),
                borderRadius: BorderRadius.circular(24),
              ),
              child: const Column(
                children: [
                  Icon(
                    Icons.auto_awesome_rounded,
                    size: 65,
                    color: gold,
                  ),
                  SizedBox(height: 15),
                  Text(
                    'VOM VERRAT ZUR VERGEBUNG',
                    style: TextStyle(
                      color: brown,
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 1.5,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 25),

            const Text(
              'Josef und seine Brüder',
              style: TextStyle(
                color: textColor,
                fontSize: 27,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 10),

            const Text(
              'Eine Geschichte über Eifersucht, Vertrauen, Hoffnung und Vergebung.',
              style: TextStyle(
                color: brown,
                fontSize: 15,
                height: 1.6,
              ),
            ),

            const SizedBox(height: 28),

            _StorySection(
              number: '01',
              title: 'Der besondere Sohn',
              text:
                  'Josef war einer der Söhne Jakobs. Sein Vater liebte ihn besonders und schenkte ihm ein wunderschönes Gewand. Josef hatte außerdem Träume, in denen seine Familie sich vor ihm verneigte. Als seine Brüder davon hörten, wurden sie immer neidischer.',
            ),

            _StorySection(
              number: '02',
              title: 'Der Verrat der Brüder',
              text:
                  'Eines Tages schickte Jakob Josef zu seinen Brüdern. Sie sahen ihn schon von Weitem und schmiedeten einen bösen Plan. Schließlich verkauften sie ihn an Händler, die ihn nach Ägypten brachten. Ihrem Vater erzählten sie, ein wildes Tier habe Josef getötet.',
            ),

            _StorySection(
              number: '03',
              title: 'Josef in Ägypten',
              text:
                  'In Ägypten wurde Josef als Diener verkauft. Obwohl er unschuldig war, kam er später ins Gefängnis. Doch Josef verlor seinen Glauben an Gott nicht. Gott half ihm, die Träume anderer Menschen zu verstehen.',
            ),

            _StorySection(
              number: '04',
              title: 'Josef wird mächtig',
              text:
                  'Der Pharao hatte beunruhigende Träume. Niemand konnte sie erklären. Josef deutete sie: Sieben Jahre würde es reichlich Nahrung geben, danach würden sieben Jahre Hungersnot folgen. Der Pharao erkannte Josefs Weisheit und machte ihn zum Verwalter über Ägypten. Josef sorgte dafür, dass Vorräte gesammelt wurden.',
            ),

            _StorySection(
              number: '05',
              title: 'Die große Vergebung',
              text:
                  'Als die Hungersnot kam, reisten Josefs Brüder nach Ägypten, um Getreide zu kaufen. Sie erkannten Josef zunächst nicht. Schließlich gab Josef sich zu erkennen. Seine Brüder bekamen Angst, doch Josef vergab ihnen. Er verstand, dass Gott selbst aus dem Bösen noch Gutes entstehen lassen konnte. Die Familie fand wieder zusammen.',
            ),

            const SizedBox(height: 20),

            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(22),
              decoration: BoxDecoration(
                color: const Color(0xFFF0E6D3),
                borderRadius: BorderRadius.circular(22),
              ),
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(
                    Icons.favorite_rounded,
                    color: gold,
                    size: 30,
                  ),
                  SizedBox(height: 12),
                  Text(
                    'Was wir daraus lernen',
                    style: TextStyle(
                      color: textColor,
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 10),
                  Text(
                    'Auch wenn das Leben manchmal ungerecht erscheint, dürfen wir die Hoffnung nicht verlieren. Gott kann uns durch schwierige Zeiten begleiten. Josef zeigt uns, dass Vergebung stärker sein kann als Hass und Rache.',
                    style: TextStyle(
                      color: brown,
                      fontSize: 15,
                      height: 1.7,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 25),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: gold,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 17),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                ),
                icon: const Icon(Icons.menu_book_rounded),
                label: const Text(
                  'ORIGINALTEXT LESEN',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    letterSpacing: 1,
                  ),
                ),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const BibleReaderPage(
                        bookId: 'GEN',
                        bookName: '1. Mose',
                        chapter: 37,
                      ),
                    ),
                  );
                },
              ),
            ),

            const SizedBox(height: 25),
          ],
        ),
      ),
    );
  }
}

class _StorySection extends StatelessWidget {
  final String number;
  final String title;
  final String text;

  const _StorySection({
    required this.number,
    required this.title,
    required this.text,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 25),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 42,
            height: 42,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: const Color(0xFFF0E6D3),
              borderRadius: BorderRadius.circular(14),
            ),
            child: Text(
              number,
              style: const TextStyle(
                color: JosefStoryPage.gold,
                fontWeight: FontWeight.bold,
                fontSize: 15,
              ),
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    color: JosefStoryPage.textColor,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  text,
                  style: const TextStyle(
                    color: JosefStoryPage.brown,
                    fontSize: 15,
                    height: 1.7,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
