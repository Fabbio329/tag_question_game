import 'package:flutter/material.dart';
import '../widgets/quest_button.dart';
import 'chapter_screen.dart';
import 'profile_screen.dart';

class MainMenuScreen extends StatelessWidget {
  const MainMenuScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        fit: StackFit.expand,
        children: [
          const _MysticBackdrop(),
          SafeArea(
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 720),
                child: LayoutBuilder(
                  builder: (context, box) {
                    final compact = box.maxWidth < 500;
                    return Padding(
                      padding: const EdgeInsets.all(24),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Icon(
                            Icons.explore,
                            size: 52,
                            color: Color(0xFFE5B65C),
                          ),
                          const SizedBox(height: 10),
                          Text(
                            'TAG QUEST',
                            style: TextStyle(
                              fontSize: compact ? 39 : 54,
                              fontWeight: FontWeight.w900,
                              letterSpacing: 4,
                              color: const Color(0xFFFFE2A1),
                              shadows: const [
                                Shadow(
                                  color: Colors.black87,
                                  blurRadius: 14,
                                  offset: Offset(2, 3),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(height: 7),
                          const Text(
                            'THE GRAMMAR CHRONICLES',
                            style: TextStyle(
                              color: Color(0xFFE5B65C),
                              fontSize: 11,
                              letterSpacing: 2.4,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 26),
                          Container(
                            padding: const EdgeInsets.all(22),
                            decoration: BoxDecoration(
                              color: const Color(0xE817243B),
                              borderRadius: BorderRadius.circular(20),
                              border: Border.all(
                                color: const Color(0x99E5B65C),
                              ),
                              boxShadow: const [
                                BoxShadow(
                                  color: Colors.black54,
                                  blurRadius: 24,
                                  offset: Offset(0, 12),
                                ),
                              ],
                            ),
                            child: Column(
                              children: [
                                const Text(
                                  'Every decision shapes your journey.',
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                const SizedBox(height: 8),
                                const Text(
                                  'Explore the lost kingdom, meet mysterious characters, and master English Tag Questions along the way.',
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                    color: Color(0xFFB9C7DA),
                                    height: 1.5,
                                  ),
                                ),
                                const SizedBox(height: 22),
                                QuestButton(
                                  label: 'START ADVENTURE',
                                  icon: Icons.play_arrow_rounded,
                                  onPressed: () => Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (_) => const ChapterScreen(),
                                    ),
                                  ),
                                ),
                                const SizedBox(height: 10),
                                QuestButton(
                                  label: 'HOW TO PLAY',
                                  icon: Icons.menu_book_outlined,
                                  outlined: true,
                                  onPressed: () => showDialog<void>(
                                    context: context,
                                    builder: (_) => AlertDialog(
                                      backgroundColor: const Color(0xFF1B2A42),
                                      title: const Text('How to play'),
                                      content: const Text(
                                        'Read the story, swipe or choose the correct Tag Question card, and learn from Mira’s explanation. Correct answers increase Knowledge. Incorrect answers reduce Energy.',
                                      ),
                                      actions: [
                                        TextButton(
                                          onPressed: () => Navigator.pop(context),
                                          child: const Text('UNDERSTOOD'),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                                const SizedBox(height: 10),
                                QuestButton(
                                  label: 'PROFILE & ACHIEVEMENTS',
                                  icon: Icons.workspace_premium_outlined,
                                  outlined: true,
                                  onPressed: () => Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (_) => const ProfileScreen(),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(height: 22),
                          const Text(
                            'A STORY-DRIVEN ENGLISH LEARNING GAME',
                            style: TextStyle(
                              color: Color(0xFF91A2BA),
                              fontSize: 9,
                              letterSpacing: 1.5,
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _MysticBackdrop extends StatelessWidget {
  const _MysticBackdrop();

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      painter: _BackdropPainter(),
      child: const DecoratedBox(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color(0x55233F60),
              Color(0xDD101827),
              Color(0xFF090F19),
            ],
          ),
        ),
      ),
    );
  }
}

class _BackdropPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final hill = Paint()..color = const Color(0xFF172A3D);
    final path = Path()
      ..moveTo(0, size.height * .62)
      ..lineTo(size.width * .18, size.height * .42)
      ..lineTo(size.width * .31, size.height * .60)
      ..lineTo(size.width * .52, size.height * .30)
      ..lineTo(size.width * .72, size.height * .59)
      ..lineTo(size.width * .87, size.height * .39)
      ..lineTo(size.width, size.height * .56)
      ..lineTo(size.width, size.height)
      ..lineTo(0, size.height)
      ..close();
    canvas.drawPath(path, hill);
    final glow = Paint()
      ..shader = RadialGradient(
        colors: [const Color(0x6655A5F2), Colors.transparent],
      ).createShader(
        Rect.fromCircle(
          center: Offset(size.width * .5, size.height * .38),
          radius: size.width * .45,
        ),
      );
    canvas.drawCircle(
      Offset(size.width * .5, size.height * .38),
      size.width * .45,
      glow,
    );
    final stars = Paint()..color = Colors.white.withValues(alpha: .38);
    for (var i = 0; i < 55; i++) {
      final x = (i * 73.0 % size.width);
      final y = (i * 47.0 % (size.height * .55));
      canvas.drawCircle(Offset(x, y), i % 5 == 0 ? 1.7 : 1, stars);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}