
import 'package:flutter/material.dart';
import '../services/favorites_service.dart';
import 'daily_story_page.dart';
import 'adam_eva_story_page.dart';
import 'abraham_story_page.dart';
import 'isaak_jakob_story_page.dart';
import 'josef_story_page.dart';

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
            const SizedBox(height: 10),
            const Text(
              'Geschichten, die uns begleiten.',
              style: TextStyle(
                color: dark,
                fontSize: 27,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 10),
            const Text(
              'Entdecke die wichtigsten Geschichten der Bibel '
              'und lerne ihre Botschaft kennen.',
              style: TextStyle(
                color: brown,
                fontSize: 15,
                height: 1.5,
              ),
            ),
            const SizedBox(height: 25),

            _StoryCard(
              number: '01',
              favoriteId: 'story_adam_eva',             
              icon: Icons.eco_rounded,
              title: 'Adam und Eva',
              subtitle: 'Der Garten Eden',
              description:
                  'Die Geschichte von der Erschaffung der Menschen '
                  'und ihrer ersten Entscheidung.',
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
              favoriteId: 'story_noah',
              icon: Icons.directions_boat_rounded,
              title: 'Noah und die große Arche',
              subtitle: 'Gottes Versprechen',
              description:
                  'Noah vertraut Gott und baut eine Arche, '
                  'die seine Familie und die Tiere rettet.',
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
              favoriteId: 'story_abraham',
              icon: Icons.landscape_rounded,
              title: 'Abraham',
              subtitle: 'Gottes Ruf und sein Versprechen',
              description:
                  'Abraham folgt Gottes Ruf und lernt, '
                  'auf seine Versprechen zu vertrauen.',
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
              favoriteId: 'story_isaak_jakob',
              title: 'Isaak und Jakob',
              icon: Icons.nightlight_round,
              subtitle: 'Gottes Weg mit einer Familie',
              description:
                  'Eine Geschichte über Familie, Fehler, Vergebung '
                  'und Gottes Treue.',
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const IsaakJakobStoryPage(),
                  ),
                );
              },
            ),

            const SizedBox(height: 16),

            _StoryCard(
              number: '05',
              favoriteId: 'story_josef',
              icon: Icons.star_rounded,
              title: 'Josef und seine Brüder',
              subtitle: 'Vom Verrat zur Vergebung',
              description:
                  'Eine Geschichte über Eifersucht, Vertrauen, '
                  'Hoffnung und Vergebung.',
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const JosefStoryPage(),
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
  static const Color gold = Color(0xFFB28B49);
  static const Color brown = Color(0xFF79694F);
  static const Color dark = Color(0xFF3D3529);

  final String number;
  final IconData icon;
  final String title;
  final String favoriteId;
  final String subtitle;
  final String description;
  final VoidCallback onTap;

  const _StoryCard({
    required this.number,
    required this.icon,
    required this.title,
    required this.favoriteId,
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
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: gold.withValues(alpha: 0.18),
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.035),
              blurRadius: 12,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Row(
          children: [
            Container(
              width: 52,
              height: 52,
              decoration: BoxDecoration(
                color: gold.withValues(alpha: 0.12),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Icon(
                icon,
                color: gold,
                size: 27,
              ),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    number,
                    style: const TextStyle(
                      color: gold,
                      fontSize: 11,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 1.5,
                    ),
                  ),
                  const SizedBox(height: 4),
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
                  const SizedBox(height: 6),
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

StatefulBuilder(
  builder: (context, setHeartState) {
    return FutureBuilder<bool>(
      future: FavoritesService.isFavorite(favoriteId),
      builder: (context, snapshot) {
        final isSaved = snapshot.data ?? false;

        return IconButton(
          onPressed: () async {
            if (isSaved) {
              await FavoritesService.removeFavorite(favoriteId);
            } else {
              await FavoritesService.addFavorite(
                id: favoriteId,
                title: title,
                subtitle: description,
                type: 'story',
              );
            }

            setHeartState(() {});
          },
          icon: Icon(
            isSaved ? Icons.favorite : Icons.favorite_border,
            color: gold,
            size: 23,
          ),
        );
      },
    );
  },
),

const Icon(
  Icons.chevron_right_rounded,
  color: gold,
),
          ],
        ),
      ),
    );
  }
}
