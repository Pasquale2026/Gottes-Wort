import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../services/favorites_service.dart';
class BibleReaderPage extends StatefulWidget {
  final String bookId;
  final String bookName;
  final int chapter;

  const BibleReaderPage({
    super.key,
    required this.bookId,
    required this.bookName,
    required this.chapter,
  });

  @override
  State<BibleReaderPage> createState() => _BibleReaderPageState();
}

class _BibleReaderPageState extends State<BibleReaderPage> {
  static const Color gold = Color(0xFFB89555);
  static const Color background = Color(0xFFFAF8F3);
  static const Color textColor = Color(0xFF332F29);

  List<dynamic> verses = [];
  int currentChapter = 1;
  int chapterCount = 0;
  bool loading = true;

  @override
  void initState() {
    super.initState();
    currentChapter = widget.chapter;
    loadChapter();
  }

  Future<void> loadChapter() async {
    setState(() {
      loading = true;
    });

    try {
      final content = await rootBundle.loadString(
        'assets/bible/json/${widget.bookId}.json',
      );

      final data = jsonDecode(content);
      final chapters = data['chapters'] as List;

      final selectedChapter = chapters.firstWhere(
        (item) => item['number'] == currentChapter,
      );

      if (!mounted) return;

      setState(() {
        chapterCount = chapters.length;
        verses = selectedChapter['verses'] as List;
        loading = false;
      });
    } catch (e) {
      if (!mounted) return;

      setState(() {
        loading = false;
        verses = [];
      });

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Das Kapitel konnte nicht geladen werden.'),
        ),
      );
    }
  }

  void changeChapter(int direction) {
    final nextChapter = currentChapter + direction;

    if (nextChapter < 1 || nextChapter > chapterCount) {
      return;
    }

    setState(() {
      currentChapter = nextChapter;
    });

    loadChapter();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: background,
      appBar: AppBar(
        backgroundColor: background,
        foregroundColor: textColor,
        elevation: 0,
        title: Text('${widget.bookName} $currentChapter'),
      ),
      body: loading
          ? const Center(
              child: CircularProgressIndicator(color: gold),
            )
          : Column(
              children: [
                Expanded(
                  child: ListView(
                    padding: const EdgeInsets.fromLTRB(22, 16, 22, 24),
                    children: [
                      Text(
                        widget.bookName.toUpperCase(),
                        style: const TextStyle(
                          color: gold,
                          fontWeight: FontWeight.bold,
                          letterSpacing: 2,
                          fontSize: 12,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'Kapitel $currentChapter',
                        style: const TextStyle(
                          color: textColor,
                          fontSize: 29,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 22),
...verses.map((verse) {
  final verseNumber = verse['number'].toString();
  final verseId =
      '${widget.bookId}_${currentChapter}_$verseNumber';

  return Padding(
    padding: const EdgeInsets.only(bottom: 17),
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: RichText(
            text: TextSpan(
              children: [
                TextSpan(
                  text: '$verseNumber  ',
                  style: const TextStyle(
                    color: gold,
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                TextSpan(
                  text: verse['text'],
                  style: const TextStyle(
                    color: textColor,
                    fontSize: 17,
                    height: 1.65,
                  ),
                ),
              ],
            ),
          ),
        ),
        FutureBuilder<bool>(
          future: FavoritesService.isFavorite(verseId),
          builder: (context, snapshot) {
            final isSaved = snapshot.data ?? false;

            return IconButton(
              visualDensity: VisualDensity.compact,
              padding: EdgeInsets.zero,
              constraints: const BoxConstraints(
                minWidth: 36,
                minHeight: 36,
              ),
              onPressed: () async {
                if (isSaved) {
                  await FavoritesService.removeFavorite(verseId);
                } else {
                  await FavoritesService.addFavorite(
                    id: verseId,
                    title: '${widget.bookName} $currentChapter, $verseNumber',
                    subtitle: verse['text'],
                    type: 'verse',
                  );
                }

                if (mounted) {
                  setState(() {});
                }
              },
              icon: Icon(
                isSaved
                    ? Icons.favorite
                    : Icons.favorite_border,
                color: gold,
                size: 22,
              ),
            );
          },
        ),
      ],
    ),
  );
}),
                      const SizedBox(height: 20),
                      const Divider(color: Color(0xFFE6DDCE)),
                      const SizedBox(height: 10),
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
                ),
                Container(
                  padding: const EdgeInsets.fromLTRB(20, 12, 20, 20),
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    border: Border(
                      top: BorderSide(color: Color(0xFFE6DDCE)),
                    ),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      TextButton.icon(
                        onPressed: currentChapter > 1
                            ? () => changeChapter(-1)
                            : null,
                        icon: const Icon(Icons.arrow_back),
                        label: const Text('Zurück'),
                        style: TextButton.styleFrom(
                          foregroundColor: gold,
                        ),
                      ),
                      Text(
                        '$currentChapter / $chapterCount',
                        style: const TextStyle(
                          color: textColor,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      TextButton(
                        onPressed: currentChapter < chapterCount
                            ? () => changeChapter(1)
                            : null,
                        style: TextButton.styleFrom(
                          foregroundColor: gold,
                        ),
                        child: const Row(
                          children: [
                            Text('Weiter'),
                            SizedBox(width: 5),
                            Icon(Icons.arrow_forward),
                          ],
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
