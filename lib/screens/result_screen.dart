import 'package:flutter/material.dart';
import '../data/game_data.dart';
import '../services/progress_service.dart';
import 'gameplay_screen.dart';
import 'chapter_screen.dart';

class ResultScreen extends StatefulWidget {
  const ResultScreen({
    super.key,
    required this.correctAnswers,
    required this.totalQuestions,
    required this.knowledge,
    required this.trust,
    required this.energy,
    required this.chapterNumber,
    this.isGameOver = false,
    this.gameOverReason,
    this.decisionNote,
    this.allyJoined,
  });

  final int correctAnswers;
  final int totalQuestions;
  final int knowledge;
  final int trust;
  final int energy;
  final int chapterNumber;
  final bool isGameOver;
  final String? gameOverReason;
  final String? decisionNote;
  final String? allyJoined;

  @override
  State<ResultScreen> createState() => _ResultScreenState();
}

class _ResultScreenState extends State<ResultScreen> {
  Chapter get chapter => chapters[widget.chapterNumber - 1];
  int get scorePercent => widget.totalQuestions == 0
      ? 0
      : ((widget.correctAnswers / widget.totalQuestions) * 100).round();
  bool get passed =>
      !widget.isGameOver && widget.energy > 0 && scorePercent >= 60;

  @override
  void initState() {
    super.initState();
    _saveProgress();
  }

  Future<void> _saveProgress() async {
    await ProgressService.recordAttempt(
      chapter: widget.chapterNumber,
      correct: widget.correctAnswers,
      total: widget.totalQuestions,
      score: scorePercent,
    );

    if (passed) {
      await ProgressService.completeChapter(
        chapter: widget.chapterNumber,
        knowledge: widget.knowledge,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final isFinalChapter = widget.chapterNumber == chapters.length;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          passed ? 'REGION STABILIZED' : 'GAME OVER',
          style: const TextStyle(
            fontSize: 14,
            letterSpacing: 1.5,
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: const Color(0xFF101827),
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFF263D58), Color(0xFF101827)],
          ),
        ),
        child: SafeArea(
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 500),
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(20),
                child: Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: const Color(0xFF17243B).withValues(alpha: .96),
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(
                      color: passed
                          ? const Color(0x99E5B65C)
                          : const Color(0x99E27B7B),
                      width: 1.8,
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Icon(
                        passed
                            ? (isFinalChapter
                                ? Icons.emoji_events
                                : Icons.verified_outlined)
                            : Icons.dangerous_outlined,
                        size: 56,
                        color: passed
                            ? const Color(0xFFE5B65C)
                            : const Color(0xFFE27B7B),
                      ),
                      const SizedBox(height: 10),
                      Text(
                        passed
                            ? (isFinalChapter
                                ? 'THE EMPIRE IS RESTORED!'
                                : '${chapter.title} Cleared!')
                            : 'EXPEDITION FAILED • GAME OVER',
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'Score: ${widget.correctAnswers}/${widget.totalQuestions} ($scorePercent%) • Trust: ${widget.trust} • Energy: ${widget.energy}',
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          color: Color(0xFFB9C7DA),
                          fontSize: 13,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 16),
                      if (!passed)
                        Container(
                          padding: const EdgeInsets.all(14),
                          decoration: BoxDecoration(
                            color: const Color(0xFF54353A),
                            borderRadius: BorderRadius.circular(14),
                            border: Border.all(color: const Color(0xFFE27B7B)),
                          ),
                          child: Text(
                            widget.gameOverReason ??
                                'Your score was below 60% or your Energy dropped to zero. Try this region again!',
                            style: const TextStyle(
                              fontSize: 14,
                              height: 1.45,
                            ),
                          ),
                        )
                      else ...[
                        if (widget.decisionNote != null)
                          Container(
                            padding: const EdgeInsets.all(13),
                            decoration: BoxDecoration(
                              color: const Color(0xFF21483F),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Text(
                              widget.decisionNote!,
                              style: const TextStyle(
                                fontSize: 13,
                                height: 1.4,
                              ),
                            ),
                          ),
                        const SizedBox(height: 10),
                        if (widget.allyJoined != null)
                          Container(
                            padding: const EdgeInsets.all(13),
                            decoration: BoxDecoration(
                              color: const Color(0xFF213350),
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(
                                color: const Color(0x66E5B65C),
                              ),
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Text(
                                  'NEW ALLY JOINED YOUR PARTY',
                                  style: TextStyle(
                                    color: Color(0xFFE5B65C),
                                    fontSize: 10,
                                    letterSpacing: 1.1,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  widget.allyJoined!,
                                  style: const TextStyle(
                                    fontSize: 13,
                                    height: 1.4,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        const SizedBox(height: 10),
                        Text(
                          chapter.nextHook,
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            color: Color(0xFFE7D5B2),
                            fontSize: 13,
                            fontStyle: FontStyle.italic,
                            height: 1.4,
                          ),
                        ),
                      ],
                      const SizedBox(height: 20),
                      if (passed && !isFinalChapter)
                        FilledButton(
                          onPressed: () {
                            Navigator.pushReplacement(
                              context,
                              MaterialPageRoute(
                                builder: (_) => GameplayScreen(
                                  chapterNumber: widget.chapterNumber + 1,
                                ),
                              ),
                            );
                          },
                          style: FilledButton.styleFrom(
                            backgroundColor: const Color(0xFFE5B65C),
                            foregroundColor: const Color(0xFF17243B),
                            padding: const EdgeInsets.symmetric(vertical: 14),
                          ),
                          child: const Text(
                            'CONTINUE TO NEXT REGION',
                            style: TextStyle(fontWeight: FontWeight.bold),
                          ),
                        )
                      else
                        FilledButton(
                          onPressed: () {
                            Navigator.pushReplacement(
                              context,
                              MaterialPageRoute(
                                builder: (_) => GameplayScreen(
                                  chapterNumber: widget.chapterNumber,
                                ),
                              ),
                            );
                          },
                          style: FilledButton.styleFrom(
                            backgroundColor: const Color(0xFFE5B65C),
                            foregroundColor: const Color(0xFF17243B),
                            padding: const EdgeInsets.symmetric(vertical: 14),
                          ),
                          child: Text(
                            passed ? 'REPLAY FINALE' : 'RETRY REGION',
                            style: const TextStyle(fontWeight: FontWeight.bold),
                          ),
                        ),
                      const SizedBox(height: 10),
                      OutlinedButton(
                        onPressed: () {
                          Navigator.pushAndRemoveUntil(
                            context,
                            MaterialPageRoute(
                              builder: (_) => const ChapterScreen(),
                            ),
                            (route) => route.isFirst,
                          );
                        },
                        style: OutlinedButton.styleFrom(
                          foregroundColor: const Color(0xFFE5B65C),
                          side: const BorderSide(color: Color(0x88E5B65C)),
                          padding: const EdgeInsets.symmetric(vertical: 13),
                        ),
                        child: const Text('BACK TO REGION MAP'),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}