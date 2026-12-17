
import 'package:flutter/material.dart';

void main() {
  runApp(const MkSportApp());
}

class MkSportApp extends StatelessWidget {
  const MkSportApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'MK SPORT',
      theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: const Color(0xFF090909),
        colorScheme: const ColorScheme.dark(
          primary: Color(0xFFD4AF37),
        ),
      ),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: const Text(
          'MK SPORT',
          style: TextStyle(
            color: Color(0xFFD4AF37),
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(18),
        children: [
          const Text(
            'مرحباً بك في MK SPORT',
            textAlign: TextAlign.center,
            style: TextStyle(
              color: Color(0xFFD4AF37),
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 25),
          const Text(
            'مباريات كرة القدم',
            textAlign: TextAlign.right,
            style: TextStyle(fontSize: 20),
          ),
          const SizedBox(height: 15),
          match('الفريق الأول', 'الفريق الثاني'),
          match('الفريق الثالث', 'الفريق الرابع'),
          match('الفريق الخامس', 'الفريق السادس'),
          const SizedBox(height: 25),
          const Text(
            'البث المباشر سيضاف لاحقاً عبر مصادر مرخصة.',
            textAlign: TextAlign.center,
            style: TextStyle(color: Colors.white54),
          ),
        ],
      ),
    );
  }

  Widget match(String home, String away) {
    return Card(
      color: const Color(0xFF1B1B1B),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            Expanded(
              child: Text(home, textAlign: TextAlign.center),
            ),
            const Text(
              'VS',
              style: TextStyle(
                color: Color(0xFFD4AF37),
                fontWeight: FontWeight.bold,
              ),
            ),
            Expanded(
              child: Text(away, textAlign: TextAlign.center),
            ),
          ],
        ),
      ),
    );
  }
}
