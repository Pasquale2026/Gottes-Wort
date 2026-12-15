import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'bible_reader_page.dart';

class BibleChaptersPage extends StatefulWidget {
  final String bookId;
  final String bookName;

  const BibleChaptersPage({
    super.key,
    required this.bookId,
    required this.bookName,
  });

  @override
  State<BibleChaptersPage> createState() => _BibleChaptersPageState();
}

class _BibleChaptersPageState extends State<BibleChaptersPage> {
  static const Color gold = Color(0xFFB89555);
  static const Color background = Color(0xFFFAF8F3);
  static const Color textColor = Color(0xFF332F29);

  int chapterCount = 0;
  bool loading = true;

  @override
  void initState() {
    super.initState();
    loadBook();
  }

  Future<void> loadBook() async {
    try {
      final content = await rootBundle.loadString(
        'assets/bible/json/${widget.bookId}.json',
      );

      final data = jsonDecode(content);
      final chapters = data['chapters'] as List;

      if (!mounted) return;

      setState(() {
        chapterCount = chapters.length;
        loading = false;
      });
    } catch (e) {
      if (!mounted) return;

      setState(() {
        loading = false;
      });

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Das Buch konnte nicht geladen werden.'),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: background,
      appBar: AppBar(
        backgroundColor: background,
        foregroundColor: textColor,
        elevation: 0,
        title: Text(widget.bookName),
      ),
      body: loading
          ? const Center(
              child: CircularProgressIndicator(
                color: gold,
              ),
            )
          : chapterCount == 0
              ? const Center(
                  child: Text('Keine Kapitel gefunden.'),
                )
              : Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'KAPITEL',
                        style: TextStyle(
                          color: gold,
                          fontWeight: FontWeight.bold,
                          letterSpacing: 3,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        widget.bookName,
                        style: const TextStyle(
                          color: textColor,
                          fontSize: 27,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 20),
                      Expanded(
                        child: GridView.builder(
                          itemCount: chapterCount,
                          gridDelegate:
                              const SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 4,
                            crossAxisSpacing: 12,
                            mainAxisSpacing: 12,
                            childAspectRatio: 1.2,
                          ),
                          itemBuilder: (context, index) {
                            final chapter = index + 1;

                            return InkWell(
                              borderRadius: BorderRadius.circular(14),
                              onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (_) => BibleReaderPage(
                                      bookId: widget.bookId,
                                      bookName: widget.bookName,
                                      chapter: chapter,
                                    ),
                                  ),
                                );
                              },
                              child: Container(
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(14),
                                  border: Border.all(
                                    color: gold.withValues(alpha: 0.3),
                                  ),
                                ),
                                child: Center(
                                  child: Text(
                                    '$chapter',
                                    style: const TextStyle(
                                      color: textColor,
                                      fontSize: 21,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                              ),
                            );
                          },
                        ),
                      ),
                    ],
                  ),
                ),
    );
  }
}
