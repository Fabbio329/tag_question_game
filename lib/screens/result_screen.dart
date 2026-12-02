import 'package:flutter/material.dart';
import '../widgets/quest_button.dart';
import 'chapter_screen.dart';
import 'main_menu_screen.dart';

class ResultScreen extends StatelessWidget {
  const ResultScreen({super.key, required this.correctAnswers, required this.totalQuestions, required this.knowledge});
  final int correctAnswers;
  final int totalQuestions;
  final int knowledge;

  @override
  Widget build(BuildContext context) {
    final score = ((correctAnswers / totalQuestions) * 100).round();
    final passed = score >= 60;
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(gradient: LinearGradient(begin: Alignment.topCenter, end: Alignment.bottomCenter, colors: [Color(0xFF263D58), Color(0xFF101827)])),
        child: SafeArea(
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 520),
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
                  Icon(passed ? Icons.emoji_events_outlined : Icons.auto_stories_outlined, size: 70, color: const Color(0xFFE5B65C)),
                  const SizedBox(height: 16),
                  Text(passed ? 'CHAPTER COMPLETE' : 'JOURNEY PAUSED', textAlign: TextAlign.center, style: const TextStyle(fontSize: 24, fontWeight: FontWeight.w900, letterSpacing: 1.2)),
                  const SizedBox(height: 7),
                  const Text('THE FORGOTTEN MAP', style: TextStyle(color: Color(0xFFE5B65C), letterSpacing: 1.6, fontSize: 10)),
                  const SizedBox(height: 23),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(24),
                    decoration: BoxDecoration(color: const Color(0xFF17243B), borderRadius: BorderRadius.circular(20), border: Border.all(color: const Color(0x99B28A46))),
                    child: Column(children: [
                      Text('$score%', style: const TextStyle(fontSize: 55, fontWeight: FontWeight.w900, color: Color(0xFFFFD98E))),
                      const Text('YOUR SCORE', style: TextStyle(color: Color(0xFF9EADC3), letterSpacing: 2, fontSize: 10)),
                      const SizedBox(height: 19),
                      _Row(label: 'Correct answers', value: '$correctAnswers / $totalQuestions'),
                      const SizedBox(height: 10),
                      _Row(label: 'Knowledge gained', value: '$knowledge / 100'),
                      const SizedBox(height: 10),
                      _Row(label: 'Chapter status', value: passed ? 'Completed' : 'Try again'),
                    ]),
                  ),
                  const SizedBox(height: 22),
                  QuestButton(label: 'BACK TO CHAPTERS', icon: Icons.map_outlined, onPressed: () => Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder: (_) => const ChapterScreen()), (route) => route.isFirst)),
                  const SizedBox(height: 10),
                  QuestButton(label: 'MAIN MENU', outlined: true, onPressed: () => Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder: (_) => const MainMenuScreen()), (route) => false)),
                ]),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _Row extends StatelessWidget {
  const _Row({required this.label, required this.value});
  final String label;
  final String value;
  @override
  Widget build(BuildContext context) => Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
    Text(label, style: const TextStyle(color: Color(0xFFB9C7DA))),
    Text(value, style: const TextStyle(fontWeight: FontWeight.bold)),
  ]);
}
