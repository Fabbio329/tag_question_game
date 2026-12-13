import 'package:flutter/material.dart';
import '../data/game_data.dart';
import 'result_screen.dart';

class DecisionScreen extends StatelessWidget {
  const DecisionScreen({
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
  Widget build(BuildContext context) {
    final chapter = chapters[chapterNumber - 1];

    return Scaffold(
      appBar: AppBar(
        title: Text(
          '${chapter.title.toUpperCase()} • CROSSROADS',
          style: const TextStyle(
            fontSize: 13,
            letterSpacing: 1.3,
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
              constraints: const BoxConstraints(maxWidth: 520),
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(20),
                child: Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: const Color(0xFF17243B).withValues(alpha: .96),
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: const Color(0x99E5B65C)),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      const Text(
                        'REGION DECISION',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: Color(0xFFE5B65C),
                          fontSize: 11,
                          letterSpacing: 1.5,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        chapter.decisionPrompt,
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          fontSize: 16,
                          height: 1.45,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 14),
                      Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: const Color(0xFF213350),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Text(
                          'PRINCESS CLUE: ${chapter.princessClue}',
                          style: const TextStyle(
                            color: Color(0xFFFFE2A1),
                            fontSize: 13,
                            height: 1.4,
                          ),
                        ),
                      ),
                      const SizedBox(height: 18),
                      FilledButton(
                        onPressed: () {
                          Navigator.pushReplacement(
                            context,
                            MaterialPageRoute(
                              builder: (_) => ResultScreen(
                                correctAnswers: correctAnswers,
                                totalQuestions: totalQuestions,
                                knowledge: knowledge,
                                trust: (trust + 10).clamp(0, 100).toInt(),
                                energy: energy,
                                chapterNumber: chapterNumber,
                                decisionNote: chapter.safeChoiceOutcome,
                                allyJoined:
                                    '${chapter.allyName} (${chapter.allyRole}) — ${chapter.allyJoinReason}',
                              ),
                            ),
                          );
                        },
                        style: FilledButton.styleFrom(
                          backgroundColor: const Color(0xFFE5B65C),
                          foregroundColor: const Color(0xFF17243B),
                          padding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 14,
                          ),
                        ),
                        child: Text(
                          chapter.safeChoiceLabel,
                          textAlign: TextAlign.center,
                          style: const TextStyle(fontWeight: FontWeight.bold),
                        ),
                      ),
                      const SizedBox(height: 12),
                      OutlinedButton(
                        onPressed: () {
                          Navigator.pushReplacement(
                            context,
                            MaterialPageRoute(
                              builder: (_) => ResultScreen(
                                correctAnswers: correctAnswers,
                                totalQuestions: totalQuestions,
                                knowledge: knowledge,
                                trust: 0,
                                energy: 0,
                                chapterNumber: chapterNumber,
                                isGameOver: true,
                                gameOverReason: chapter.riskyChoiceOutcome,
                              ),
                            ),
                          );
                        },
                        style: OutlinedButton.styleFrom(
                          foregroundColor: const Color(0xFFFFB4B4),
                          side: const BorderSide(color: Color(0x99E27B7B)),
                          padding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 14,
                          ),
                        ),
                        child: Text(
                          chapter.riskyChoiceLabel,
                          textAlign: TextAlign.center,
                          style: const TextStyle(fontWeight: FontWeight.bold),
                        ),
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