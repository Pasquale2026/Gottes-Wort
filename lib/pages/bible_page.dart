import 'package:flutter/material.dart';
import 'bible_chapters_page.dart';

class BibleBook {
  final String id;
  final String name;

  const BibleBook(this.id, this.name);
}

class BiblePage extends StatelessWidget {
  const BiblePage({super.key});

  static const Color gold = Color(0xFFB89555);
  static const Color background = Color(0xFFFAF8F3);
  static const Color textColor = Color(0xFF332F29);

  static const List<BibleBook> oldTestament = [
    BibleBook('GEN', '1. Mose'),
    BibleBook('EXO', '2. Mose'),
    BibleBook('LEV', '3. Mose'),
    BibleBook('NUM', '4. Mose'),
    BibleBook('DEU', '5. Mose'),
    BibleBook('JOS', 'Josua'),
    BibleBook('JDG', 'Richter'),
    BibleBook('RUT', 'Ruth'),
    BibleBook('1SA', '1. Samuel'),
    BibleBook('2SA', '2. Samuel'),
    BibleBook('1KI', '1. Könige'),
    BibleBook('2KI', '2. Könige'),
    BibleBook('1CH', '1. Chronik'),
    BibleBook('2CH', '2. Chronik'),
    BibleBook('EZR', 'Esra'),
    BibleBook('NEH', 'Nehemia'),
    BibleBook('EST', 'Esther'),
    BibleBook('JOB', 'Hiob'),
    BibleBook('PSA', 'Psalmen'),
    BibleBook('PRO', 'Sprüche'),
    BibleBook('ECC', 'Prediger'),
    BibleBook('SNG', 'Hohelied'),
    BibleBook('ISA', 'Jesaja'),
    BibleBook('JER', 'Jeremia'),
    BibleBook('LAM', 'Klagelieder'),
    BibleBook('EZK', 'Hesekiel'),
    BibleBook('DAN', 'Daniel'),
    BibleBook('HOS', 'Hosea'),
    BibleBook('JOL', 'Joel'),
    BibleBook('AMO', 'Amos'),
    BibleBook('OBA', 'Obadja'),
    BibleBook('JON', 'Jona'),
    BibleBook('MIC', 'Micha'),
    BibleBook('NAM', 'Nahum'),
    BibleBook('HAB', 'Habakuk'),
    BibleBook('ZEP', 'Zephanja'),
    BibleBook('HAG', 'Haggai'),
    BibleBook('ZEC', 'Sacharja'),
    BibleBook('MAL', 'Maleachi'),
  ];

  static const List<BibleBook> newTestament = [
    BibleBook('MAT', 'Matthäus'),
    BibleBook('MRK', 'Markus'),
    BibleBook('LUK', 'Lukas'),
    BibleBook('JHN', 'Johannes'),
    BibleBook('ACT', 'Apostelgeschichte'),
    BibleBook('ROM', 'Römer'),
    BibleBook('1CO', '1. Korinther'),
    BibleBook('2CO', '2. Korinther'),
    BibleBook('GAL', 'Galater'),
    BibleBook('EPH', 'Epheser'),
    BibleBook('PHP', 'Philipper'),
    BibleBook('COL', 'Kolosser'),
    BibleBook('1TH', '1. Thessalonicher'),
    BibleBook('2TH', '2. Thessalonicher'),
    BibleBook('1TI', '1. Timotheus'),
    BibleBook('2TI', '2. Timotheus'),
    BibleBook('TIT', 'Titus'),
    BibleBook('PHM', 'Philemon'),
    BibleBook('HEB', 'Hebräer'),
    BibleBook('JAS', 'Jakobus'),
    BibleBook('1PE', '1. Petrus'),
    BibleBook('2PE', '2. Petrus'),
    BibleBook('1JN', '1. Johannes'),
    BibleBook('2JN', '2. Johannes'),
    BibleBook('3JN', '3. Johannes'),
    BibleBook('JUD', 'Judas'),
    BibleBook('REV', 'Offenbarung'),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: background,
      appBar: AppBar(
        backgroundColor: background,
        foregroundColor: textColor,
        elevation: 0,
        title: const Text('Die Bibel'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(18),
        children: [
          const Text(
            'DAS WORT GOTTES',
            style: TextStyle(
              color: gold,
              fontSize: 12,
              fontWeight: FontWeight.bold,
              letterSpacing: 3,
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            'Die Heilige Schrift',
            style: TextStyle(
              color: textColor,
              fontSize: 28,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            'Entdecke die Bücher des Alten und Neuen Testaments.',
            style: TextStyle(
              color: Color(0xFF81796D),
              fontSize: 14,
              height: 1.5,
            ),
          ),
          const SizedBox(height: 24),
          _buildTestament(
            context,
            'ALTES TESTAMENT',
            oldTestament,
          ),
          const SizedBox(height: 18),
          _buildTestament(
            context,
            'NEUES TESTAMENT',
            newTestament,
          ),
          const SizedBox(height: 24),
          const Text(
            'Lutherbibel 1912 · Übersetzung von Martin Luther · Public Domain · Quelle: eBible.org',
            textAlign: TextAlign.center,
            style: TextStyle(
              color: Color(0xFF8A8174),
              fontSize: 11,
              height: 1.5,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTestament(
    BuildContext context,
    String title,
    List<BibleBook> books,
  ) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: gold.withValues(alpha: 0.25),
        ),
      ),
      child: ExpansionTile(
        initiallyExpanded: title == 'ALTES TESTAMENT',
        iconColor: gold,
        collapsedIconColor: gold,
        title: Text(
          title,
          style: const TextStyle(
            color: textColor,
            fontWeight: FontWeight.bold,
            letterSpacing: 1.5,
          ),
        ),
        children: books.map((book) {
          return ListTile(
            title: Text(
              book.name,
              style: const TextStyle(
                color: textColor,
                fontSize: 15,
              ),
            ),
            trailing: const Icon(
              Icons.arrow_forward_ios,
              size: 15,
              color: gold,
            ),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => BibleChaptersPage(
                    bookId: book.id,
                    bookName: book.name,
                  ),
                ),
              );
            },
          );
        }).toList(),
      ),
    );
  }
}
