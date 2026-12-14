
import 'package:flutter/material.dart';

void main() {
  runApp(const GottesWortApp());
}

class GottesWortApp extends StatelessWidget {
  const GottesWortApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'GOTTES WORT',
      theme: ThemeData(
        scaffoldBackgroundColor: const Color(0xFFF5EFE3),
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFFB28B49),
        ),
        useMaterial3: true,
      ),
      home: const WelcomePage(),
    );
  }
}

class WelcomePage extends StatelessWidget {
  const WelcomePage({super.key});

  static const gold = Color(0xFFB28B49);
  static const beige = Color(0xFFF5EFE3);
  static const brown = Color(0xFF79694F);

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
              beige,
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
                color: gold,
              ),
              const SizedBox(height: 25),
              const Text(
                'GOTTES WORT',
                style: TextStyle(
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 4,
                  color: gold,
                ),
              ),
              const SizedBox(height: 12),
              const Text(
                'Jeden Tag ein Stück näher zu Gott.',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 16,
                  color: brown,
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
                      backgroundColor: gold,
                      foregroundColor: Colors.white,
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                    ),
                    onPressed: () {},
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
