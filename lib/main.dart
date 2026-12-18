
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:video_player/video_player.dart';

void main() {
  runApp(const MkSportApp());
}

const gold = Color(0xFFD4AF37);
const black = Color(0xFF090909);
class M3UChannel {
  final String name;
  final String url;

  const M3UChannel({
    required this.name,
    required this.url,
  });
}

Future<List<M3UChannel>> loadM3UChannels() async {
  final content = await rootBundle.loadString('assets/mk_sport.m3u');
  final lines = content.split(RegExp(r'\r?\n'));

  final channels = <M3UChannel>[];
  String? channelName;

  for (final rawLine in lines) {
    final line = rawLine.trim();

    if (line.isEmpty) continue;

    if (line.startsWith('#EXTINF:')) {
      final commaIndex = line.lastIndexOf(',');
      channelName = commaIndex >= 0
          ? line.substring(commaIndex + 1).trim()
          : null;
    } else if (!line.startsWith('#') && channelName != null) {
      channels.add(M3UChannel(
        name: channelName,
        url: line,
      ));
      channelName = null;
    }
  }

  return channels;
}
// أضف روابط البث المرخصة هنا لاحقاً
const Map<String, String> streamUrls = {
  'beIN SPORTS 1': '',
  'beIN SPORTS 2': '',
  'beIN SPORTS 3': '',
  'SSC 1': '',
  'SSC 2': '',
  'AD SPORTS 1': '',
  'AD SPORTS 2': '',
  'العراقية الرياضية': '',
  'قنوات رياضية عالمية': '',
};

class MkSportApp extends StatelessWidget {
  const MkSportApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'MK SPORT',
      theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: black,
        colorScheme: const ColorScheme.dark(
          primary: gold,
        ),
      ),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  final List<Map<String, dynamic>> packages = const [
    {
      'name': 'beIN SPORTS',
      'channels': ['beIN SPORTS 1', 'beIN SPORTS 2', 'beIN SPORTS 3']
    },
    {
      'name': 'SSC SPORTS',
      'channels': ['SSC 1', 'SSC 2']
    },
    {
      'name': 'AD SPORTS',
      'channels': ['AD SPORTS 1', 'AD SPORTS 2']
    },
    {
      'name': 'القنوات العراقية',
      'channels': ['العراقية الرياضية']
    },
    {
      'name': 'القنوات العالمية',
      'channels': ['قنوات رياضية عالمية']
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: black,
        centerTitle: true,
        title: const Text(
          'MK SPORT',
          style: TextStyle(
            color: gold,
            fontWeight: FontWeight.bold,
            fontSize: 25,
          ),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Center(
            child: Text(
              'مرحباً بك في MK SPORT',
              style: TextStyle(
                color: gold,
                fontSize: 21,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          const SizedBox(height: 20),
          ...packages.map((package) {
            return Card(
              color: const Color(0xFF191919),
              margin: const EdgeInsets.only(bottom: 13),
              child: ListTile(
                leading: const Icon(
                  Icons.sports_soccer,
                  color: gold,
                  size: 32,
                ),
                title: Text(
                  package['name'],
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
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
                        packageName: package['name'],
                        channels: List<String>.from(package['channels']),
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
  final String packageName;
  final List<String> channels;

  const ChannelsPage({
    super.key,
    required this.packageName,
    required this.channels,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: black,
      appBar: AppBar(
        backgroundColor: black,
        foregroundColor: gold,
        title: Text(packageName),
      ),
      body: FutureBuilder<List<M3UChannel>>(
        future: loadM3UChannels(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(
              child: CircularProgressIndicator(color: gold),
            );
          }

          if (snapshot.hasError) {
            return const Center(
              child: Text(
                'تعذر تحميل قائمة القنوات',
                style: TextStyle(color: Colors.white),
              ),
            );
          }

          final playlistChannels = snapshot.data ?? [];

          if (playlistChannels.isEmpty) {
            return const Center(
              child: Text(
                'لم تتم إضافة قنوات بعد',
                style: TextStyle(color: gold, fontSize: 18),
              ),
            );
          }

          return ListView.builder(
            itemCount: playlistChannels.length,
            itemBuilder: (context, index) {
              final channel = playlistChannels[index];

              return ListTile(
                leading: const Icon(Icons.play_circle_fill, color: gold),
                title: Text(
                  channel.name,
                  style: const TextStyle(color: Colors.white),
                ),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => PlayerPage(
                        channelName: channel.name,
                      ),
                    ),
                  );
                },
              );
            },
          );
        },
      ),
    );
  }
}

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: black,
        title: Text(packageName),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: channels.map((channel) {
          return Card(
            color: const Color(0xFF191919),
            child: ListTile(
              leading: const Icon(
                Icons.live_tv,
                color: gold,
                size: 30,
              ),
              title: Text(channel),
              trailing: const Icon(
                Icons.play_circle_fill,
                color: gold,
                size: 30,
              ),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => PlayerPage(channelName: channel),
                  ),
                );
              },
            ),
          );
        }).toList(),
      ),
    );
  }
}

class PlayerPage extends StatefulWidget {
  final String channelName;

  const PlayerPage({
    super.key,
    required this.channelName,
  });

  @override
  State<PlayerPage> createState() => _PlayerPageState();
}

class _PlayerPageState extends State<PlayerPage> {
  VideoPlayerController? controller;
  bool loading = false;
  String? errorMessage;

  @override
  void initState() {
    super.initState();
    startPlayer();
  }

  Future<void> startPlayer() async {
    final url = streamUrls[widget.channelName] ?? '';

    if (url.isEmpty) return;

    setState(() => loading = true);

    final video = VideoPlayerController.networkUrl(Uri.parse(url));

    try {
      await video.initialize();
      if (!mounted) {
        await video.dispose();
        return;
      }

      controller = video;
      await controller!.play();
    } catch (_) {
      await video.dispose();
      errorMessage = 'تعذر تشغيل البث حالياً';
    }

    if (mounted) {
      setState(() => loading = false);
    }
  }

  @override
  void dispose() {
    controller?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final hasUrl =
        (streamUrls[widget.channelName] ?? '').isNotEmpty;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: black,
        title: Text(widget.channelName),
      ),
      body: Center(
        child: AspectRatio(
          aspectRatio: 16 / 9,
          child: Container(
            width: double.infinity,
            color: const Color(0xFF151515),
            child: !hasUrl
                ? Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: const [
                      Icon(
                        Icons.sports_soccer,
                        color: gold,
                        size: 65,
                      ),
                      SizedBox(height: 12),
                      Text(
                        'MK SPORT',
                        style: TextStyle(
                          color: gold,
                          fontSize: 27,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: 10),
                      Text(
                        'البث غير متاح حالياً',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 17,
                        ),
                      ),
                      SizedBox(height: 6),
                      Text(
                        'سيتم إضافة رابط البث المرخص لاحقاً',
                        style: TextStyle(
                          color: Colors.white54,
                          fontSize: 12,
                        ),
                      ),
                    ],
                  )
                : loading
                    ? const Center(
                        child: CircularProgressIndicator(
                          color: gold,
                        ),
                      )
                    : errorMessage != null
                        ? Center(child: Text(errorMessage!))
                        : controller != null &&
                                controller!.value.isInitialized
                            ? Stack(
                                alignment: Alignment.bottomCenter,
                                children: [
                                  VideoPlayer(controller!),
                                  VideoProgressIndicator(
                                    controller!,
                                    allowScrubbing: true,
                                  ),
                                  Align(
                                    alignment: Alignment.center,
                                    child: IconButton(
                                      iconSize: 55,
                                      color: gold,
                                      icon: Icon(
                                        controller!.value.isPlaying
                                            ? Icons.pause_circle
                                            : Icons.play_circle,
                                      ),
                                      onPressed: () {
                                        setState(() {
                                          controller!.value.isPlaying
                                              ? controller!.pause()
                                              : controller!.play();
                                        });
                                      },
                                    ),
                                  ),
                                ],
                              )
                            : const Center(
                                child: Text('جاري تجهيز المشغّل'),
                              ),
          ),
        ),
      ),
    );
  }
}
