import 'package:flutter/material.dart';
import '../services/progress_service.dart';
import '../widgets/quest_button.dart';
import 'chapter_screen.dart';
import 'main_menu_screen.dart';

class ResultScreen extends StatefulWidget {
  const ResultScreen({
    super.key,
    required this.correctAnswers,
    required this.totalQuestions,
    required this.knowledge,
    required this.trust,
    required this.energy,
    required this.chapterNumber,
  });

  final int correctAnswers;
  final int totalQuestions;
  final int knowledge;
  final int trust;
  final int energy;
  final int chapterNumber;

  @override
  State<ResultScreen> createState() => _ResultScreenState();
}

class _ResultScreenState extends State<ResultScreen> {
  bool _saving = true;
  bool _saved = false;

  int get score => ((widget.correctAnswers / widget.totalQuestions) * 100).round();
  bool get passed => score >= 60 && widget.energy > 0 && widget.trust > 0;

  @override
  void initState() {
    super.initState();
    _saveResult();
  }

  Future<void> _saveResult() async {
    await ProgressService.recordAttempt(chapter: widget.chapterNumber, correct: widget.correctAnswers, total: widget.totalQuestions, score: score);
    if (passed) {
      await ProgressService.completeChapter(chapter: widget.chapterNumber, knowledge: widget.knowledge);
    }
    if (mounted) setState(() { _saving = false; _saved = true; });
  }

  @override
  Widget build(BuildContext context) {
    final title = widget.energy <= 0 || widget.trust <= 0
        ? 'GAME OVER'
        : passed && widget.chapterNumber == 6
            ? 'THE KINGDOM RESTORED'
            : passed ? 'CHAPTER COMPLETE' : 'JOURNEY PAUSED';
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(gradient: LinearGradient(begin: Alignment.topCenter, end: Alignment.bottomCenter, colors: [Color(0xFF263D58), Color(0xFF101827)])),
        child: SafeArea(
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 520),
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(24),
                child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
                  const SizedBox(height: 25),
                  Icon(passed ? (widget.chapterNumber == 6 ? Icons.castle_outlined : Icons.emoji_events_outlined) : Icons.auto_stories_outlined, size: 70, color: const Color(0xFFE5B65C)),
                  const SizedBox(height: 16),
                  Text(title, textAlign: TextAlign.center, style: const TextStyle(fontSize: 25, fontWeight: FontWeight.w900, letterSpacing: 1.2)),
                  const SizedBox(height: 7),
                  Text('CHAPTER ${widget.chapterNumber.toString().padLeft(2, '0')}', style: const TextStyle(color: Color(0xFFE5B65C), letterSpacing: 1.6, fontSize: 10)),
                  const SizedBox(height: 23),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(24),
                    decoration: BoxDecoration(color: const Color(0xFF17243B), borderRadius: BorderRadius.circular(20), border: Border.all(color: const Color(0x99B28A46))),
                    child: Column(children: [
                      Text('$score%', style: const TextStyle(fontSize: 55, fontWeight: FontWeight.w900, color: Color(0xFFFFD98E))),
                      const Text('YOUR SCORE', style: TextStyle(color: Color(0xFF9EADC3), letterSpacing: 2, fontSize: 10)),
                      const SizedBox(height: 19),
                      _Row(label: 'Correct answers', value: '${widget.correctAnswers} / ${widget.totalQuestions}'),
                      const SizedBox(height: 10),
                      _Row(label: 'Knowledge', value: '${widget.knowledge} / 100'),
                      const SizedBox(height: 10),
                      _Row(label: 'Trust', value: '${widget.trust} / 100'),
                      const SizedBox(height: 10),
                      _Row(label: 'Energy', value: '${widget.energy} / 100'),
                      const SizedBox(height: 10),
                      _Row(label: 'Chapter status', value: passed ? 'Completed' : 'Not completed'),
                    ]),
                  ),
                  const SizedBox(height: 14),
                  if (_saving)
                    const CircularProgressIndicator(color: Color(0xFFE5B65C))
                  else
                    Text(
                      passed
                          ? (widget.chapterNumber == 6
                              ? 'You completed the final trial! Mira has helped restore the kingdom. Your Chapter 6 result has been saved.'
                              : 'Progress saved. The next chapter is unlocked!')
                          : 'Reach 60% and keep Energy and Trust above zero to complete this chapter.',
                      textAlign: TextAlign.center,
                      style: const TextStyle(color: Color(0xFFB9C7DA), height: 1.4, fontSize: 12),
                    ),
                  const SizedBox(height: 22),
                  QuestButton(label: 'BACK TO CHAPTERS', icon: Icons.map_outlined, onPressed: _saving ? () {} : () => Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder: (_) => const ChapterScreen()), (route) => route.isFirst)),
                  const SizedBox(height: 10),
                  QuestButton(label: 'MAIN MENU', outlined: true, onPressed: _saving ? () {} : () => Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder: (_) => const MainMenuScreen()), (route) => false)),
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
