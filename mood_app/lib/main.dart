import 'package:flutter/material.dart';

void main() => runApp(const MoodApp());

class MoodApp extends StatelessWidget {
  const MoodApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Mood App',
      theme: ThemeData(useMaterial3: true, splashFactory: InkRipple.splashFactory),
      home: const MoodHome(),
    );
  }
}

class Mood {
  final String id;
  final String label;
  final Color color;
  final IconData icon;
  final String text;
  final String message;
  final List<IconData> sceneIcons;

  const Mood({
    required this.id,
    required this.label,
    required this.color,
    required this.icon,
    required this.text,
    required this.message,
    required this.sceneIcons,
  });
}

const List<Mood> moods = [
  Mood(
    id: 'feliz',
    label: 'Feliz',
    color: Color(0xFFFFD600),
    icon: Icons.sentiment_very_satisfied,
    text: 'Hoje estou feliz!',
    message: 'Você escolheu o humor Feliz.\nQue bom ver essa energia positiva!',
    sceneIcons: [Icons.wb_sunny, Icons.auto_awesome, Icons.star],
  ),
  Mood(
    id: 'triste',
    label: 'Triste',
    color: Color(0xFF78909C),
    icon: Icons.sentiment_very_dissatisfied,
    text: 'Que tristeza...',
    message: 'Você escolheu o humor Triste.\nTudo vai melhorar, tenha fé!',
    sceneIcons: [Icons.cloud, Icons.water_drop, Icons.umbrella],
  ),
  Mood(
    id: 'animado',
    label: 'Animado',
    color: Color(0xFFFF6D00),
    icon: Icons.bolt,
    text: 'Energia total!',
    message: 'Você escolheu o humor Animado.\nNada vai te parar hoje!',
    sceneIcons: [Icons.bolt, Icons.local_fire_department, Icons.star],
  ),
  Mood(
    id: 'calmo',
    label: 'Calmo',
    color: Color(0xFF29B6F6),
    icon: Icons.cloud,
    text: 'Momento de tranquilidade.',
    message: 'Você escolheu o humor Calmo.\nRespire fundo e aproveite.',
    sceneIcons: [Icons.cloud, Icons.air, Icons.water_drop],
  ),
  Mood(
    id: 'bravo',
    label: 'Bravo',
    color: Color(0xFFE53935),
    icon: Icons.mood_bad,
    text: 'Estou com raiva!',
    message: 'Você escolheu o humor Bravo.\nTente respirar e se acalmar.',
    sceneIcons: [Icons.local_fire_department, Icons.whatshot, Icons.warning_amber],
  ),
  Mood(
    id: 'surpreso',
    label: 'Surpreso',
    color: Color(0xFF9C27B0),
    icon: Icons.celebration,
    text: 'Uau, que surpresa!',
    message: 'Você escolheu o humor Surpreso.\nA vida é cheia de surpresas!',
    sceneIcons: [Icons.auto_awesome, Icons.celebration, Icons.star_border],
  ),
];

class MoodHome extends StatefulWidget {
  const MoodHome({super.key});

  @override
  State<MoodHome> createState() => _MoodHomeState();
}

class _MoodHomeState extends State<MoodHome> {
  Mood? _mood;
  bool _showMessage = false;
  bool _showScene = false;

  void _select(Mood mood) {
    setState(() {
      _mood = mood;
      _showMessage = false;
      _showScene = false;
    });
    Future.delayed(const Duration(milliseconds: 400), () {
      if (mounted) {
        setState(() {
          _showMessage = true;
          _showScene = true;
        });
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final mood = _mood;
    final containerColor = mood?.color ?? Colors.grey.shade200;
    final containerSize = mood != null ? 280.0 : 200.0;
    final borderRadius = mood != null ? 48.0 : 100.0;

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
          child: Column(
            children: [
              const SizedBox(height: 8),
              Text(
                'Mood App',
                style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
              ),
              const SizedBox(height: 6),
              Text(
                'Escolha seu humor e veja a tela ganhar vida!',
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: Colors.grey.shade600,
                    ),
              ),
              const SizedBox(height: 28),
              AnimatedContainer(
                duration: const Duration(milliseconds: 600),
                curve: Curves.easeInOut,
                width: containerSize,
                height: containerSize,
                decoration: BoxDecoration(
                  color: containerColor,
                  borderRadius: BorderRadius.circular(borderRadius),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      mood?.icon ?? Icons.face,
                      size: 72,
                      color: mood != null ? Colors.white : Colors.grey,
                    ),
                    const SizedBox(height: 12),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: Text(
                        mood?.text ?? 'Como você está hoje?',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: mood != null ? Colors.white : Colors.grey,
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              AnimatedOpacity(
                opacity: _showMessage ? 1.0 : 0.0,
                duration: const Duration(milliseconds: 600),
                child: SizedBox(
                  height: 44,
                  child: mood != null
                      ? Text(
                          mood.message,
                          textAlign: TextAlign.center,
                          style: const TextStyle(fontSize: 14),
                        )
                      : null,
                ),
              ),
              const SizedBox(height: 4),
              AnimatedOpacity(
                opacity: _showScene ? 1.0 : 0.0,
                duration: const Duration(milliseconds: 700),
                child: SizedBox(
                  height: 64,
                  child: mood != null
                      ? MoodScene(key: ValueKey(mood.id), mood: mood)
                      : null,
                ),
              ),
              const SizedBox(height: 20),
              Wrap(
                spacing: 10,
                runSpacing: 10,
                alignment: WrapAlignment.center,
                children: moods.map((m) {
                  final isSelected = _mood?.id == m.id;
                  return ElevatedButton(
                    onPressed: () => _select(m),
                    style: ElevatedButton.styleFrom(
                      backgroundColor:
                          isSelected ? m.color : Colors.grey.shade100,
                      foregroundColor:
                          isSelected ? Colors.white : Colors.black87,
                      elevation: isSelected ? 4 : 0,
                    ),
                    child: Text(m.label),
                  );
                }).toList(),
              ),
              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }
}

class MoodScene extends StatelessWidget {
  final Mood mood;

  const MoodScene({super.key, required this.mood});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: mood.sceneIcons.asMap().entries.map((entry) {
        return TweenAnimationBuilder<double>(
          tween: Tween(begin: 0.0, end: 1.0),
          duration: Duration(milliseconds: 500 + entry.key * 150),
          curve: Curves.elasticOut,
          builder: (context, value, _) {
            return Transform.scale(
              scale: value,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 14),
                child: Icon(entry.value, size: 36, color: mood.color),
              ),
            );
          },
        );
      }).toList(),
    );
  }
}
