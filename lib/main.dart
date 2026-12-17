
import 'package:flutter/material.dart';

void main() {
  runApp(const MkSportApp());
}

const gold = Color(0xFFD4AF37);

class MkSportApp extends StatelessWidget {
  const MkSportApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'MK SPORT',
      theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: const Color(0xFF090909),
        colorScheme: const ColorScheme.dark(primary: gold),
      ),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final List<String> teams = [
    'ريال مدريد',
    'برشلونة',
    'ليفربول',
    'مانشستر سيتي',
    'بايرن ميونخ',
    'باريس سان جيرمان',
    'مانشستر يونايتد',
    'أرسنال',
  ];

  void addTeam() {
    final controller = TextEditingController();

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: const Color(0xFF202020),
        title: const Text('إضافة فريق'),
        content: TextField(
          controller: controller,
          autofocus: true,
          decoration: const InputDecoration(
            hintText: 'اكتب اسم الفريق',
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('إلغاء'),
          ),
          TextButton(
            onPressed: () {
              final name = controller.text.trim();
              if (name.isNotEmpty && !teams.contains(name)) {
                setState(() => teams.add(name));
              }
              Navigator.pop(context);
            },
            child: const Text(
              'إضافة',
              style: TextStyle(color: gold),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        backgroundColor: Colors.black,
        title: const Text(
          'MK SPORT',
          style: TextStyle(
            color: gold,
            fontWeight: FontWeight.bold,
            fontSize: 26,
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        backgroundColor: gold,
        foregroundColor: Colors.black,
        onPressed: addTeam,
        icon: const Icon(Icons.add),
        label: const Text('إضافة فريق'),
      ),
      body: Directionality(
        textDirection: TextDirection.rtl,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            const SizedBox(height: 15),
            const Text(
              'مرحباً بك في MK SPORT',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: gold,
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 30),
            const Text(
              'الفرق المشاركة',
              style: TextStyle(
                fontSize: 21,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 15),
            ...teams.map((team) => Card(
              color: const Color(0xFF1B1B1B),
              child: ListTile(
                leading: const CircleAvatar(
                  backgroundColor: Color(0xFFD4AF37),
                  child: Icon(
                    Icons.sports_soccer,
                    color: Colors.black,
                  ),
                ),
                title: Text(
                  team,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                trailing: IconButton(
                  icon: const Icon(
                    Icons.delete_outline,
                    color: Colors.redAccent,
                  ),
                  onPressed: () {
                    setState(() => teams.remove(team));
                  },
                ),
              ),
            )),
            const SizedBox(height: 30),
            const Text(
              'البث المباشر سيضاف لاحقاً عبر مصادر مرخصة.',
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.white54),
            ),
          ],
        ),
      ),
    );
  }
}
