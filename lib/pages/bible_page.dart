
import 'package:flutter/material.dart';

class BiblePage extends StatelessWidget {
  const BiblePage({super.key});

  static const Color gold = Color(0xFFB89555);
  static const Color background = Color(0xFFFAF8F3);
  static const Color textColor = Color(0xFF332F29);

  static const List<String> oldTestament = [
    '1. Mose',
    '2. Mose',
    '3. Mose',
    '4. Mose',
    '5. Mose',
    'Josua',
    'Richter',
    'Rut',
    '1. Samuel',
    '2. Samuel',
    '1. Könige',
    '2. Könige',
    '1. Chronik',
    '2. Chronik',
    'Esra',
    'Nehemia',
    'Ester',
    'Hiob',
    'Psalmen',
    'Sprüche',
    'Prediger',
    'Hohelied',
    'Jesaja',
    'Jeremia',
    'Klagelieder',
    'Hesekiel',
    'Daniel',
    'Hosea',
    'Joel',
    'Amos',
    'Obadja',
    'Jona',
    'Micha',
    'Nahum',
    'Habakuk',
    'Zefanja',
    'Haggai',
    'Sacharja',
    'Maleachi',
  ];

  static const List<String> newTestament = [
    'Matthäus',
    'Markus',
    'Lukas',
    'Johannes',
    'Apostelgeschichte',
    'Römer',
    '1. Korinther',
    '2. Korinther',
    'Galater',
    'Epheser',
    'Philipper',
    'Kolosser',
    '1. Thessalonicher',
    '2. Thessalonicher',
    '1. Timotheus',
    '2. Timotheus',
    'Titus',
    'Philemon',
    'Hebräer',
    'Jakobus',
    '1. Petrus',
    '2. Petrus',
    '1. Johannes',
    '2. Johannes',
    '3. Johannes',
    'Judas',
    'Offenbarung',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: background,
      appBar: AppBar(
        backgroundColor: background,
        foregroundColor: textColor,
        elevation: 0,
        title: const Text(
          'Die Bibel',
          style: TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          const Text(
            'GOTTES WORT',
            style: TextStyle(
              color: gold,
              fontSize: 13,
              letterSpacing: 3,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            'Entdecke die Bibel',
            style: TextStyle(
              color: textColor,
              fontSize: 27,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            '66 Bücher voller Geschichten, Weisheit und Hoffnung.',
            style: TextStyle(
              color: Colors.black54,
              fontSize: 15,
            ),
          ),
          const SizedBox(height: 25),

          _buildTestament(
            title: 'Altes Testament',
            subtitle: '39 Bücher',
            books: oldTestament,
            icon: Icons.menu_book,
          ),

          const SizedBox(height: 16),

          _buildTestament(
            title: 'Neues Testament',
            subtitle: '27 Bücher',
            books: newTestament,
            icon: Icons.auto_stories,
          ),
        ],
      ),
    );
  }

  Widget _buildTestament({
    required String title,
    required String subtitle,
    required List<String> books,
    required IconData icon,
  }) {
    return Card(
      color: Colors.white,
      elevation: 1,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      child: ExpansionTile(
        leading: Icon(
          icon,
          color: gold,
          size: 28,
        ),
        title: Text(
          title,
          style: const TextStyle(
            color: textColor,
            fontWeight: FontWeight.bold,
            fontSize: 18,
          ),
        ),
        subtitle: Text(
          subtitle,
          style: const TextStyle(color: Colors.black54),
        ),
        iconColor: gold,
        collapsedIconColor: gold,
        children: books.map((book) {
          return ListTile(
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 24,
            ),
            title: Text(
              book,
              style: const TextStyle(
                color: textColor,
                fontSize: 15,
              ),
            ),
            trailing: const Icon(
              Icons.chevron_right,
              color: gold,
            ),
            onTap: () {
              // Kapitel und Bibeltexte ergänzen wir später.
            },
          );
        }).toList(),
      ),
    );
  }
}
