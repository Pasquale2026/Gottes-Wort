import 'pages/bible_page.dart';
import 'pages/daily_story_page.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const GottesWortApp());
}

class GottesWortApp extends StatelessWidget {
  const GottesWortApp({super.key});

  static const gold = Color(0xFFB28B49);
  static const beige = Color(0xFFF5EFE3);
  static const brown = Color(0xFF79694F);
  static const dark = Color(0xFF3D3529);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'GOTTES WORT',
      theme: ThemeData(
        scaffoldBackgroundColor: beige,
        colorScheme: ColorScheme.fromSeed(seedColor: gold),
        useMaterial3: true,
      ),
      home: const WelcomePage(),
    );
  }
}

class WelcomePage extends StatelessWidget {
  const WelcomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color(0xFFFFFCF6),
              GottesWortApp.beige,
            ],
          ),
        ),
        child: SafeArea(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Spacer(),
              const Icon(
                Icons.add,
                size: 95,
                color: GottesWortApp.gold,
              ),
              const SizedBox(height: 25),
              const Text(
                'GOTTES WORT',
                style: TextStyle(
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 4,
                  color: GottesWortApp.gold,
                ),
              ),
              const SizedBox(height: 12),
              const Text(
                'Jeden Tag ein Stück näher zu Gott.',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 16,
                  color: GottesWortApp.brown,
                ),
              ),
              const Spacer(),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 32),
                child: SizedBox(
                  width: double.infinity,
                  height: 58,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: GottesWortApp.gold,
                      foregroundColor: Colors.white,
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                    ),
                    onPressed: () {
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const HomePage(),
                        ),
                      );
                    },
                    child: const Text(
                      "LOS GEHT'S",
                      style: TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 2,
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 35),
            ],
          ),
        ),
      ),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(22),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 15),

              const Text(
                'GOTTES WORT',
                style: TextStyle(
                  color: GottesWortApp.gold,
                  fontSize: 17,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 3,
                ),
              ),

              const SizedBox(height: 28),

              const Text(
                'Schön, dass du da bist.',
                style: TextStyle(
                  fontSize: 27,
                  fontWeight: FontWeight.bold,
                  color: GottesWortApp.dark,
                ),
              ),

              const SizedBox(height: 8),

              const Text(
                'Nimm dir einen Moment für Gottes Wort.',
                style: TextStyle(
                  fontSize: 15,
                  color: GottesWortApp.brown,
                ),
              ),

              const SizedBox(height: 28),

              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(22),
                decoration: BoxDecoration(
                  color: const Color(0xFFE9DFC9),
                  borderRadius: BorderRadius.circular(22),
                ),
                child: const Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'VERS DES TAGES',
                      style: TextStyle(
                        color: GottesWortApp.gold,
                        fontSize: 13,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 2,
                      ),
                    ),
                    SizedBox(height: 18),
                    Icon(
                      Icons.format_quote,
                      color: GottesWortApp.gold,
                      size: 35,
                    ),
                    SizedBox(height: 8),
                    Text(
                      'Der Herr ist mein Hirte, mir wird nichts mangeln.',
                      style: TextStyle(
                        fontSize: 21,
                        height: 1.5,
                        fontWeight: FontWeight.w600,
                        color: GottesWortApp.dark,
                      ),
                    ),
                    SizedBox(height: 14),
                    Text(
                      'Psalm 23,1',
                      style: TextStyle(
                        color: GottesWortApp.brown,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 30),

              const Text(
                'ENTDECKE GOTTES WORT',
                style: TextStyle(
                  color: GottesWortApp.brown,
                  fontSize: 13,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 2,
                ),
              ),

              const SizedBox(height: 16),

              MenuCard(
                icon: Icons.menu_book_rounded,
                title: 'Die Bibel',
                subtitle: 'Altes und Neues Testament',
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const BiblePage(),
                    ),
                  );
                },
              ),

MenuCard(
  icon: Icons.auto_stories_rounded,
  title: 'Geschichte des Tages',
  subtitle: 'Die Bibel einfach verstehen',
  onTap: () {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const DailyStoryPage(),
      ),
    );
  },
),

              MenuCard(
                icon: Icons.wb_sunny_outlined,
                title: 'Gebet des Tages',
                subtitle: 'Finde einen Moment der Ruhe',
                onTap: () {},
              ),

              MenuCard(
                icon: Icons.favorite_border,
                title: 'Meine Favoriten',
                subtitle: 'Deine gespeicherten Inhalte',
                onTap: () {},
              ),

              const SizedBox(height: 25),

              const Center(
                child: Text(
                  'Jeden Tag ein Stück näher zu Gott.',
                  style: TextStyle(
                    color: GottesWortApp.brown,
                    fontSize: 13,
                    fontStyle: FontStyle.italic,
                  ),
                ),
              ),

              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}

class MenuCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  const MenuCard({
    super.key,
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      color: const Color(0xFFFFFCF6),
      elevation: 0,
      margin: const EdgeInsets.only(bottom: 12),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(17),
        side: const BorderSide(
          color: Color(0xFFE9DFC9),
        ),
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 17,
          vertical: 9,
        ),
        leading: Icon(
          icon,
          color: GottesWortApp.gold,
          size: 29,
        ),
        title: Text(
          title,
          style: const TextStyle(
            color: GottesWortApp.dark,
            fontWeight: FontWeight.bold,
            fontSize: 16,
          ),
        ),
        subtitle: Text(
          subtitle,
          style: const TextStyle(
            color: GottesWortApp.brown,
            fontSize: 12,
          ),
        ),
        trailing: const Icon(
          Icons.arrow_forward_ios,
          size: 16,
          color: GottesWortApp.gold,
        ),
        onTap: onTap,
      ),
    );
  }
}
