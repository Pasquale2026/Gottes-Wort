
import 'package:flutter/material.dart';

import 'daily_story_page.dart';
import 'adam_eva_story_page.dart';
import 'abraham_story_page.dart';

class StoryListPage extends StatelessWidget {
  const StoryListPage({super.key});

  static const beige = Color(0xFFF5EFE3);
  static const gold = Color(0xFFB28B49);
  static const brown = Color(0xFF79694F);
  static const dark = Color(0xFF3D3529);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: beige,
      appBar: AppBar(
        backgroundColor: beige,
        foregroundColor: dark,
        elevation: 0,
        title: const Text(
          'Alle Bibelgeschichten',
          style: TextStyle(
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(22),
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
                'Entdecke die Menschen, Ereignisse und Botschaften der Bibel – einfach und verständlich erzählt.',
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
            ],
          ),
        ),
      ),
    );
  }
}

class _StoryCard extends StatelessWidget {
  const _StoryCard({
    required this.number,
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.description,
    required this.onTap,
  });

  final String number;
  final IconData icon;
  final String title;
  final String subtitle;
  final String description;
  final VoidCallback onTap;

  static const gold = Color(0xFFB28B49);
  static const brown = Color(0xFF79694F);
  static const dark = Color(0xFF3D3529);

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Colors.white,
      elevation: 1,
      shadowColor: gold.withOpacity(0.12),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
      ),
      child: InkWell(
        borderRadius: BorderRadius.circular(20),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Row(
            children: [
              Container(
                width: 58,
                height: 58,
                decoration: BoxDecoration(
                  color: const Color(0xFFF5EFE3),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Icon(
                  icon,
                  color: gold,
                  size: 30,
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'GESCHICHTE $number',
                      style: const TextStyle(
                        color: gold,
                        fontSize: 10,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 1.2,
                      ),
                    ),
                    const SizedBox(height: 5),
                    Text(
                      title,
                      style: const TextStyle(
                        color: dark,
                        fontSize: 17,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 3),
                    Text(
                      subtitle,
                      style: const TextStyle(
                        color: brown,
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 7),
                    Text(
                      description,
                      style: const TextStyle(
                        color: brown,
                        fontSize: 12,
                        height: 1.4,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              const Icon(
                Icons.arrow_forward_ios_rounded,
                color: gold,
                size: 16,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
