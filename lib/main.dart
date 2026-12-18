
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:video_player/video_player.dart';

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
      'beIN SPORTS NEWS',
    ],
    'SSC SPORTS': [
      'SSC 1',
      'SSC 2',
      'SSC 3',
      'SSC EXTRA 1',
    ],
    'AD SPORTS': [
      'AD SPORTS 1',
      'AD SPORTS 2',
    ],
    'القنوات العراقية': [
      'العراقية الرياضية',
      'الرابعة الرياضية',
    ],
    'القنوات العالمية': [
      'Eurosport',
      'Sky Sports',
      'Sport TV',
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
            fontSize: 26,
            fontWeight: FontWeight.bold,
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
              color: gold,
              fontSize: 23,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 20),
          ...packages.entries.map((entry) {
            return Card(
              color: const Color(0xFF222222),
              margin: const EdgeInsets.only(bottom: 14),
              child: ListTile(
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
        title: Text(name, style: const TextStyle(color: gold)),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(14),
        itemCount: channels.length,
        itemBuilder: (context, index) {
          return Card(
            color: const Color(0xFF222222),
            child: ListTile(
              leading: const CircleAvatar(
                backgroundColor: gold,
                child: Icon(Icons.tv, color: Colors.black),
              ),
              title: Text(
                channels[index],
                style: const TextStyle(color: Colors.white),
              ),
              trailing: const Icon(
                Icons.play_circle_fill,
                color: gold,
                size: 32,
              ),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => PlayerPage(
                      channelName: channels[index],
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
  String? error;

  // أضف رابط البث المرخص هنا لاحقاً.
  static const String streamUrl = '';

  Future<void> startPlayer() async {
    if (streamUrl.isEmpty) {
      setState(() {
        error = 'لم تتم إضافة رابط البث بعد';
      });
      return;
    }

    setState(() {
      loading = true;
      error = null;
    });

    try {
      final video = VideoPlayerController.networkUrl(
        Uri.parse(streamUrl),
      );

      await video.initialize();
      await video.play();

      if (!mounted) {
        await video.dispose();
        return;
      }

      setState(() {
        controller = video;
        loading = false;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        loading = false;
        error = 'تعذر تشغيل البث';
      });
    }
  }

  Future<void> toggleFullscreen() async {
    final isFullscreen =
        MediaQuery.of(context).orientation ==
        Orientation.landscape;

    await SystemChrome.setPreferredOrientations(
      isFullscreen
          ? [DeviceOrientation.portraitUp]
          : [
              DeviceOrientation.landscapeLeft,
              DeviceOrientation.landscapeRight,
            ],
    );
  }

  @override
  void dispose() {
    controller?.dispose();
    SystemChrome.setPreferredOrientations([
      DeviceOrientation.portraitUp,
    ]);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final video = controller;

    return Scaffold(
      backgroundColor: black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        title: Text(
          widget.channelName,
          style: const TextStyle(color: gold),
        ),
      ),
      body: Column(
        children: [
          const SizedBox(height: 25),
          AspectRatio(
            aspectRatio: 16 / 9,
            child: Container(
              color: Colors.black,
              child: video != null && video.value.isInitialized
                  ? VideoPlayer(video)
                  : Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Icon(
                            Icons.sports_soccer,
                            color: gold,
                            size: 65,
                          ),
                          const SizedBox(height: 12),
                          const Text(
                            'MK SPORT',
                            style: TextStyle(
                              color: gold,
                              fontSize: 27,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          if (loading)
                            const CircularProgressIndicator(
                              color: gold,
                            ),
                          if (error != null)
                            Padding(
                              padding: const EdgeInsets.all(8),
                              child: Text(
                                error!,
                                style: const TextStyle(
                                  color: Colors.white70,
                                ),
                              ),
                            ),
                        ],
                      ),
                    ),
            ),
          ),
          const SizedBox(height: 20),
          if (video != null && video.value.isInitialized)
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                IconButton(
                  onPressed: () {
                    setState(() {
                      video.value.isPlaying
                          ? video.pause()
                          : video.play();
                    });
                  },
                  icon: Icon(
                    video.value.isPlaying
                        ? Icons.pause_circle
                        : Icons.play_circle,
                    color: gold,
                    size: 42,
                  ),
                ),
                IconButton(
                  onPressed: () {
                    setState(() {
                      video.setVolume(
                        video.value.volume > 0 ? 0 : 1,
                      );
                    });
                  },
                  icon: Icon(
                    video.value.volume > 0
                        ? Icons.volume_up
                        : Icons.volume_off,
                    color: gold,
                    size: 32,
                  ),
                ),
                IconButton(
                  onPressed: toggleFullscreen,
                  icon: const Icon(
                    Icons.fullscreen,
                    color: gold,
                    size: 36,
                  ),
                ),
              ],
            )
          else
            ElevatedButton.icon(
              onPressed: loading ? null : startPlayer,
              style: ElevatedButton.styleFrom(
                backgroundColor: gold,
                foregroundColor: Colors.black,
              ),
              icon: const Icon(Icons.play_arrow),
              label: const Text('تشغيل القناة'),
            ),
          const Spacer(),
          const Padding(
            padding: EdgeInsets.all(16),
            child: Text(
              'MK SPORT | SPORTS LIVE',
              style: TextStyle(
                color: gold,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
