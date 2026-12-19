import 'package:flutter/material.dart';

class DailyPrayerPage extends StatelessWidget {
  const DailyPrayerPage({super.key});

  static const Color background = Color(0xFFFAF8F3);
  static const Color gold = Color(0xFFB89555);
  static const Color textColor = Color(0xFF332F29);
  static const Color brown = Color(0xFF79694F);

  static const List<Map<String, String>> prayers = [
    {
      'title': 'Ein Gebet für einen neuen Tag',
      'text': 'Lieber Gott,\n\n'
          'danke für diesen neuen Tag und für das Geschenk des Lebens. '
          'Begleite mich auf meinen Wegen. Schenke mir Kraft für schwierige '
          'Momente, Geduld mit meinen Mitmenschen und ein offenes Herz für '
          'alles Gute.\n\n'
          'Lass mich heute erkennen, wie viel Grund es gibt, dankbar zu sein. '
          'Beschütze meine Familie und alle Menschen, die mir am Herzen liegen.\n\n'
          'Amen.',
    },
    {
      'title': 'Ein Gebet um Kraft',
      'text': 'Lieber Gott,\n\n'
          'manchmal fühle ich mich schwach und weiß nicht, wie es weitergehen soll. '
          'Bitte gib mir neue Kraft und Mut. Hilf mir, nicht aufzugeben und '
          'Vertrauen in meinen Weg zu haben.\n\n'
          'Erinnere mich daran, dass ich nicht allein bin und dass Du mich '
          'begleitest, auch wenn ich den Weg noch nicht erkennen kann.\n\n'
          'Amen.',
    },
    {
      'title': 'Ein Gebet für die Familie',
      'text': 'Lieber Gott,\n\n'
          'ich lege meine Familie in Deine Hände. Schütze unsere Kinder, '
          'schenke uns Gesundheit, Zusammenhalt und Liebe.\n\n'
          'Hilf uns, einander zuzuhören, geduldig miteinander zu sein und '
          'auch in schwierigen Zeiten zusammenzuhalten.\n\n'
          'Lass unser Zuhause ein Ort des Friedens und der Geborgenheit sein.\n\n'
          'Amen.',
    },
    {
      'title': 'Ein Gebet für Frieden',
      'text': 'Lieber Gott,\n\n'
          'schenke meinem Herzen Ruhe und Frieden. Nimm meine Sorgen und '
          'meine Ängste und hilf mir, Dir zu vertrauen.\n\n'
          'Zeige mir, wie ich Frieden weitergeben kann – durch meine Worte, '
          'meine Gedanken und meine Taten.\n\n'
          'Amen.',
    },
    {
      'title': 'Ein Gebet für Dankbarkeit',
      'text': 'Lieber Gott,\n\n'
          'danke für die Menschen an meiner Seite, für die kleinen Freuden '
          'des Alltags und für all das Gute, das ich manchmal übersehe.\n\n'
          'Hilf mir, nicht nur auf das zu schauen, was mir fehlt, sondern '
          'auch das wertzuschätzen, was ich bereits habe.\n\n'
          'Amen.',
    },
  ];

  @override
  Widget build(BuildContext context) {
    final now = DateTime.now();
    final dayOfYear =
        now.difference(DateTime(now.year, 1, 1)).inDays;

    final prayerIndex = dayOfYear % prayers.length;
    final prayer = prayers[prayerIndex];

    return Scaffold(
      backgroundColor: background,
      appBar: AppBar(
        title: const Text('Gebet des Tages'),
        backgroundColor: background,
        foregroundColor: textColor,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const SizedBox(height: 25),

            const Icon(
              Icons.volunteer_activism_outlined,
              size: 65,
              color: gold,
            ),

            const SizedBox(height: 25),

            const Text(
              'EIN MOMENT MIT GOTT',
              style: TextStyle(
                color: brown,
                fontSize: 12,
                letterSpacing: 2,
                fontWeight: FontWeight.w600,
              ),
            ),

            const SizedBox(height: 15),

            Text(
              prayer['title']!,
              textAlign: TextAlign.center,
              style: const TextStyle(
                color: textColor,
                fontSize: 25,
                fontWeight: FontWeight.w600,
              ),
            ),

            const SizedBox(height: 30),

            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(25),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(22),
                border: Border.all(
                  color: gold.withValues(alpha: 0.25),
                ),
              ),
              child: Text(
                prayer['text']!,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  color: textColor,
                  fontSize: 17,
                  height: 1.8,
                ),
              ),
            ),

            const SizedBox(height: 30),

            const Text(
              'Nimm dir einen Augenblick der Ruhe.',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: brown,
                fontSize: 14,
                fontStyle: FontStyle.italic,
              ),
            ),

            const SizedBox(height: 25),
          ],
        ),
      ),
    );
  }
}
