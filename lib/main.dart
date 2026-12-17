
import 'package:flutter/material.dart';

void main() {
  runApp(const MKSport());
}

const gold = Color(0xFFFFD700);
const black = Color(0xFF101010);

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

  final Map<String, List<String>> packages = const {
    'beIN SPORTS': [
      'beIN SPORTS 1',
      'beIN SPORTS 2',
      'beIN SPORTS 3',
      'beIN SPORTS 4',
      'beIN SPORTS NEWS',
    ],
    'SSC SPORTS': [
      'SSC 1',
      'SSC 2',
      'SSC 3',
      'SSC EXTRA 1',
      'SSC EXTRA 2',
    ],
    'AD SPORTS': [
      'AD SPORTS 1',
      'AD SPORTS 2',
      'AD SPORTS PREMIUM',
    ],
    'القنوات العراقية': [
      'قناة العراقية الرياضية',
      'قناة الرابعة الرياضية',
      'قناة الكأس العراقية',
    ],
    'القنوات العالمية': [
      'Eurosport',
      'Sport TV',
      'Sky Sports',
      'DAZN',
    ],
  };

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        centerTitle: true,
        title: const Text(
          'MK SPORT',
          style: TextStyle(
            color: gold,
            fontSize: 27,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Text(
            'عالم الرياضة بين يديك',
            textAlign: TextAlign.center,
            style: TextStyle(
              color: gold,
              fontSize: 23,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 25),
          ...packages.entries.map((entry) {
            return Card(
              color: const Color(0xFF222222),
              margin: const EdgeInsets.only(bottom: 15),
              child: ListTile(
                contentPadding: const EdgeInsets.all(15),
                leading: const CircleAvatar(
                  backgroundColor: gold,
                  child: Icon(
                    Icons.sports_soccer,
                    color: Colors.black,
                  ),
                ),
                title: Text(
                  entry.key,
                  style: const TextStyle(
                    color: gold,
                    fontWeight: FontWeight.bold,
                    fontSize: 18,
                  ),
                ),
                subtitle: Text(
                  '${entry.value.length} قنوات',
                  style: const TextStyle(color: Colors.white70),
                ),
                trailing: const Icon(
                  Icons.arrow_forward_ios,
                  color: gold,
                ),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => ChannelsPage(
                        name: entry.key,
                        channels: entry.value,
                      ),
                    ),
                  );
                },
              ),
            );
          }),
        ],
      ),
    );
  }
}

class ChannelsPage extends StatelessWidget {
  final String name;
  final List<String> channels;

  const ChannelsPage({
    super.key,
    required this.name,
    required this.channels,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        title: Text(
          name,
          style: const TextStyle(color: gold),
        ),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(15),
        itemCount: channels.length,
        itemBuilder: (context, index) {
          return Card(
            color: const Color(0xFF222222),
            margin: const EdgeInsets.only(bottom: 12),
            child: ListTile(
              leading: const CircleAvatar(
                backgroundColor: gold,
                child: Icon(Icons.tv, color: Colors.black),
              ),
              title: Text(
                channels[index],
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
              trailing: const Icon(
                Icons.play_circle_fill,
                color: gold,
                size: 32,
              ),
              onTap: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text(
                      'سيتم تفعيل المشاهدة بعد ربط مصدر البث المرخّص',
                    ),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}
