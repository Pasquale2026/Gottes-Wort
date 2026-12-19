import 'package:flutter/material.dart';
import '../services/favorites_service.dart';

class FavoritesPage extends StatefulWidget {
  const FavoritesPage({super.key});

  @override
  State<FavoritesPage> createState() => _FavoritesPageState();
}

class _FavoritesPageState extends State<FavoritesPage> {
  static const Color background = Color(0xFFFAF8F3);
  static const Color gold = Color(0xFFB89555);
  static const Color textColor = Color(0xFF332F29);
  static const Color brown = Color(0xFF79694F);

  List<Map<String, dynamic>> favorites = [];
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    loadFavorites();
  }

  Future<void> loadFavorites() async {
    final result = await FavoritesService.getFavorites();

    if (!mounted) return;

    setState(() {
      favorites = result;
      isLoading = false;
    });
  }

  Future<void> removeFavorite(String id) async {
    await FavoritesService.removeFavorite(id);
    await loadFavorites();
  }

  IconData getIcon(String type) {
    switch (type) {
      case 'verse':
        return Icons.menu_book_rounded;
      case 'story':
        return Icons.auto_stories_rounded;
      default:
        return Icons.favorite_rounded;
    }
  }

  String getTypeName(String type) {
    switch (type) {
      case 'verse':
        return 'Bibelvers';
      case 'story':
        return 'Bibelgeschichte';
      default:
        return 'Gespeicherter Inhalt';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: background,
      appBar: AppBar(
        title: const Text('Meine Favoriten'),
        backgroundColor: background,
        foregroundColor: textColor,
        elevation: 0,
      ),
      body: isLoading
          ? const Center(
              child: CircularProgressIndicator(color: gold),
            )
          : favorites.isEmpty
              ? Center(
                  child: Padding(
                    padding: const EdgeInsets.all(30),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Icon(
                          Icons.favorite_border_rounded,
                          size: 75,
                          color: gold,
                        ),
                        const SizedBox(height: 25),
                        const Text(
                          'Noch keine Favoriten',
                          style: TextStyle(
                            fontSize: 23,
                            fontWeight: FontWeight.w600,
                            color: textColor,
                          ),
                        ),
                        const SizedBox(height: 12),
                        const Text(
                          'Hier findest du später deine gespeicherten '
                          'Bibelverse und Geschichten.',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 15,
                            height: 1.6,
                            color: brown,
                          ),
                        ),
                      ],
                    ),
                  ),
                )
              : ListView(
                  padding: const EdgeInsets.all(20),
                  children: [
                    const Text(
                      'DEINE LIEBSTEN INHALTE',
                      style: TextStyle(
                        color: brown,
                        fontSize: 12,
                        letterSpacing: 2,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 18),
                    ...favorites.map((favorite) {
                      final id = favorite['id'] as String;
                      final type = favorite['type'] as String;

                      return Container(
                        margin: const EdgeInsets.only(bottom: 14),
                        padding: const EdgeInsets.all(18),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(18),
                          border: Border.all(
                            color: gold.withValues(alpha: 0.2),
                          ),
                        ),
                        child: Row(
                          children: [
                            Icon(
                              getIcon(type),
                              color: gold,
                              size: 30,
                            ),
                            const SizedBox(width: 15),
                            Expanded(
                              child: Column(
                                crossAxisAlignment:
                                    CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    favorite['title'] ?? '',
                                    style: const TextStyle(
                                      color: textColor,
                                      fontSize: 16,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                  const SizedBox(height: 5),
                                  Text(
                                    favorite['subtitle'] ?? '',
                                    style: const TextStyle(
                                      color: brown,
                                      fontSize: 13,
                                    ),
                                  ),
                                  const SizedBox(height: 7),
                                  Text(
                                    getTypeName(type),
                                    style: const TextStyle(
                                      color: gold,
                                      fontSize: 11,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            IconButton(
                              onPressed: () => removeFavorite(id),
                              icon: const Icon(
                                Icons.favorite,
                                color: gold,
                              ),
                              tooltip: 'Aus Favoriten entfernen',
                            ),
                          ],
                        ),
                      );
                    }),
                  ],
                ),
    );
  }
}

