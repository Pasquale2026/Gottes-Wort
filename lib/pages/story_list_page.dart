
import 'package:flutter/material.dart';

import 'daily_story_page.dart';
import 'adam_eva_story_page.dart';
import 'abraham_story_page.dart';
import 'isaak_jakob_story_page.dart';

class StoryListPage extends StatelessWidget {
  const StoryListPage({super.key});

  static const Color beige = Color(0xFFF5EFE3);
  static const Color gold = Color(0xFFB28B49);
  static const Color brown = Color(0xFF79694F);
  static const Color dark = Color(0xFF3D3529);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: beige,
      appBar: AppBar(
        title: const Text('Alle Bibelgeschichten'),
        backgroundColor: beige,
        foregroundColor: dark,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'GOTTES WORT',
              style: TextStyle(
                color: gold,
                fontSize: 13,
                fontWeight: FontWeight.bold,
                letterSpacing: 2,
              ),
            ),
            const SizedBox(height: 12),
            const Text(
              'Geschichten, die uns begleiten.',
              style: TextStyle(
                color: dark,
                fontSize: 25,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 10),
            const Text(
              'Entdecke die Menschen, Ereignisse und Botschaften '
              'der Bibel – einfach und verständlich erzählt.',
              style: TextStyle(
                color: brown,
                fontSize: 15,
                height: 1.6,
              ),
            ),
            const SizedBox(height: 28),

            _StoryCard(
              number: '01',
              icon: Icons.eco_rounded,
              title: 'Adam und Eva',
              subtitle: 'Der Garten Eden',
              description:
                  'Die ersten Menschen und ihre Entscheidung im Paradies.',
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const AdamEvaStoryPage(),
                  ),
                );
              },
            ),

            const SizedBox(height: 16),

            _StoryCard(
              number: '02',
              icon: Icons.directions_boat_rounded,
              title: 'Noah und die große Arche',
              subtitle: 'Gottes Versprechen',
              description:
                  'Eine Geschichte über Vertrauen, Hoffnung und einen Neuanfang.',
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const DailyStoryPage(),
                  ),
                );
              },
            ),

            const SizedBox(height: 16),

            _StoryCard(
              number: '03',
              icon: Icons.landscape_rounded,
              title: 'Abraham',
              subtitle: 'Gottes Ruf und sein Versprechen',
              description:
                  'Ein Mann, der Gott vertraute und sich auf einen neuen Weg machte.',
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const AbrahamStoryPage(),
                  ),
                );
              },
            ),

            const SizedBox(height: 16),

            _StoryCard(
              number: '04',
              icon: Icons.nightlight_round,
              title: 'Isaak und Jakob',
              subtitle: 'Gottes Weg mit einer Familie',
              description:
                  'Eine Geschichte über Familie, Fehler, Vergebung und Gottes Treue.',
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const IsaakJakobStoryPage(),
                  ),
                );
              },
            ),

            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }
}

class _StoryCard extends StatelessWidget {
  final String number;
  final IconData icon;
  final String title;
  final String subtitle;
  final String description;
  final VoidCallback onTap;

  const _StoryCard({
    required this.number,
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.description,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(20),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: StoryListPage.gold.withValues(alpha: 0.18),
          ),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 52,
              height: 52,
              decoration: BoxDecoration(
                color: StoryListPage.gold.withValues(alpha: 0.12),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Icon(
                icon,
                color: StoryListPage.gold,
                size: 27,
              ),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'GESCHICHTE $number',
                    style: const TextStyle(
                      color: StoryListPage.gold,
                      fontSize: 10,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 1.2,
                    ),
                  ),
                  const SizedBox(height: 5),
                  Text(
                    title,
                    style: const TextStyle(
                      color: StoryListPage.dark,
                      fontSize: 17,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 3),
                  Text(
                    subtitle,
                    style: const TextStyle(
                      color: StoryListPage.brown,
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    description,
                    style: const TextStyle(
                      color: StoryListPage.brown,
                      fontSize: 13,
                      height: 1.5,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 6),
            const Icon(
              Icons.chevron_right_rounded,
              color: StoryListPage.gold,
            ),
          ],
        ),
      ),
    );
  }
}
