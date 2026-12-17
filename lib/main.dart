
import 'package:flutter/material.dart';

void main() {
  runApp(const MKSport());
}

class MKSport extends StatelessWidget {
  const MKSport({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark(),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  final List<Map<String, dynamic>> packages = const [
    {'name': 'beIN SPORTS', 'icon': Icons.sports_soccer},
    {'name': 'SSC SPORTS', 'icon': Icons.live_tv},
    {'name': 'AD SPORTS', 'icon': Icons.sports},
    {'name': 'القنوات العراقية', 'icon': Icons.tv},
    {'name': 'القنوات العالمية', 'icon': Icons.public},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF101010),
      appBar: AppBar(
        backgroundColor: Colors.black,
        centerTitle: true,
        title: const Text(
          'MK SPORT',
          style: TextStyle(
            color: Color(0xFFFFD700),
            fontWeight: FontWeight.bold,
            fontSize: 25,
          ),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Text(
            'باقات القنوات الرياضية',
            textAlign: TextAlign.center,
            style: TextStyle(
              color: Color(0xFFFFD700),
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 20),
          ...packages.map((item) => Card(
            color: const Color(0xFF202020),
            margin: const EdgeInsets.only(bottom: 14),
            child: ListTile(
              leading: Icon(
                item['icon'],
                color: const Color(0xFFFFD700),
                size: 35,
              ),
              title: Text(
                item['name'],
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
              trailing: const Icon(
                Icons.arrow_forward_ios,
                color: Color(0xFFFFD700),
              ),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => PackagePage(
                      packageName: item['name'],
                    ),
                  ),
                );
              },
            ),
          )),
        ],
      ),
    );
  }
}

class PackagePage extends StatelessWidget {
  final String packageName;

  const PackagePage({super.key, required this.packageName});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF101010),
      appBar: AppBar(
        backgroundColor: Colors.black,
        title: Text(
          packageName,
          style: const TextStyle(color: Color(0xFFFFD700)),
        ),
      ),
      body: const Center(
        child: Text(
          'سيتم إضافة القنوات هنا',
          style: TextStyle(
            color: Colors.white,
            fontSize: 20,
          ),
        ),
      ),
    );
  }
}
