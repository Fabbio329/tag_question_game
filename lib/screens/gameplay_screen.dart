import 'package:flutter/material.dart';
import '../data/game_data.dart';
import 'result_screen.dart';
import 'decision_screen.dart';

class GameplayScreen extends StatefulWidget {
  const GameplayScreen({super.key, this.chapterNumber = 1});
  final int chapterNumber;

  @override
  State<GameplayScreen> createState() => _GameplayScreenState();
}

class _GameplayScreenState extends State<GameplayScreen> {
  int index = 0;
  int knowledge = 0;
  int trust = 100;
  int energy = 100;
  int correctAnswers = 0;
  int? selected;
  bool answered = false;
  bool wrongRouteTriggered = false;
  String? gameOverReason;
  double dragX = 0;

  Chapter get chapter => chapters[widget.chapterNumber - 1];
  List<Question> get questions =>
      chapterQuestionSets[widget.chapterNumber] ?? chapterOneQuestions;
  Question get question => questions[index];

  List<String> get activeCompanions {
    final list = <String>['Mira'];
    if (widget.chapterNumber >= 2) list.add('Bram');
    if (widget.chapterNumber >= 3) list.add('Lyra');
    if (widget.chapterNumber >= 4) list.add('Kael');
    return list;
  }

  void choose(int option) {
    if (answered || option < 0 || option >= question.options.length) return;
    final correct = option == question.correctIndex;
    setState(() {
      dragX = 0;
      selected = option;
      answered = true;
      if (correct) {
        correctAnswers++;
        knowledge = (knowledge + 15).clamp(0, 100).toInt();
        trust = (trust + 5).clamp(0, 100).toInt();
      } else if (question.isRouteChoice) {
        energy = 0;
        wrongRouteTriggered = true;
        gameOverReason = question.wrongRouteReason ??
            'You took the wrong path and lost the trail of Princess Elara.';
      } else {
        energy = (energy - 25).clamp(0, 100).toInt();
        trust = (trust - 5).clamp(0, 100).toInt();
        if (energy <= 0) {
          gameOverReason =
              'Your tag-magic backfired too many times and your Energy ran out.';
        }
      }
    });
  }

  void next() {
    if (energy <= 0 || wrongRouteTriggered) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (_) => ResultScreen(
            correctAnswers: correctAnswers,
            totalQuestions: questions.length,
            knowledge: knowledge,
            trust: trust,
            energy: energy,
            chapterNumber: widget.chapterNumber,
            isGameOver: true,
            gameOverReason:
                gameOverReason ?? 'Your expedition collapsed before the seal.',
          ),
        ),
      );
      return;
    }
    if (index == questions.length - 1) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (_) => DecisionScreen(
            correctAnswers: correctAnswers,
            totalQuestions: questions.length,
            knowledge: knowledge,
            trust: trust,
            energy: energy,
            chapterNumber: widget.chapterNumber,
          ),
        ),
      );
      return;
    }
    setState(() {
      index++;
      selected = null;
      answered = false;
      dragX = 0;
    });
  }

  @override
  Widget build(BuildContext context) {
    final leftOption = question.options.isNotEmpty ? question.options[0] : '';
    final rightOption = question.options.length > 1 ? question.options[1] : '';
    final showLeftChoice = !answered && dragX < -18;
    final showRightChoice =
        !answered && dragX > 18 && question.options.length > 1;
    final isCorrect = answered && selected == question.correctIndex;
    final isFatal = answered && (energy <= 0 || wrongRouteTriggered);

    return Scaffold(
      appBar: AppBar(
        title: Text(
          chapter.regionName.toUpperCase(),
          style: const TextStyle(
            fontSize: 13,
            letterSpacing: 1.3,
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: const Color(0xFF101827),
      ),
      body: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: answered ? next : null,
        child: Container(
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
                constraints: const BoxConstraints(maxWidth: 480),
                child: SingleChildScrollView(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 18,
                    vertical: 14,
                  ),
                  child: Column(
                    children: [
                      _TopStatBar(
                        knowledge: knowledge,
                        trust: trust,
                        energy: energy,
                        progress: (index + 1) / questions.length,
                        companions: activeCompanions,
                      ),
                      const SizedBox(height: 12),
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: const Color(0xFF17243B).withValues(alpha: .95),
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(
                            color: question.isRouteChoice
                                ? const Color(0xFFE27B7B)
                                : const Color(0x88E5B65C),
                          ),
                        ),
                        child: Column(
                          children: [
                            Text(
                              question.isRouteChoice
                                  ? 'DANGER • WRONG ANSWER = WRONG PATH (GAME OVER)'
                                  : 'GOAL: ${chapter.goal}',
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                color: question.isRouteChoice
                                    ? const Color(0xFFFF9E9E)
                                    : const Color(0xFF9EADC3),
                                fontSize: 11,
                                height: 1.35,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              'STEP ${index + 1}/${questions.length} • ${question.speaker.toUpperCase()}',
                              style: const TextStyle(
                                color: Color(0xFFE5B65C),
                                fontSize: 11,
                                letterSpacing: 1.2,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 6),
                            Text(
                              '“${question.dialogue}”',
                              textAlign: TextAlign.center,
                              style: const TextStyle(
                                color: Color(0xFFE7D5B2),
                                fontSize: 14,
                                fontStyle: FontStyle.italic,
                                height: 1.4,
                              ),
                            ),
                            const SizedBox(height: 10),
                            Text(
                              question.statement,
                              textAlign: TextAlign.center,
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 25,
                                fontWeight: FontWeight.w900,
                                height: 1.25,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 14),
                      Stack(
                        alignment: Alignment.center,
                        children: [
                          GestureDetector(
                            key: ValueKey(index),
                            onHorizontalDragUpdate: !answered
                                ? (details) => setState(
                                      () => dragX = (dragX + details.delta.dx)
                                          .clamp(-140, 140),
                                    )
                                : null,
                            onHorizontalDragEnd: !answered
                                ? (_) {
                                    if (dragX < -55) {
                                      choose(0);
                                    } else if (dragX > 55 &&
                                        question.options.length > 1) {
                                      choose(1);
                                    } else {
                                      setState(() => dragX = 0);
                                    }
                                  }
                                : null,
                            child: AnimatedContainer(
                              duration: const Duration(milliseconds: 150),
                              transform: Matrix4.translationValues(dragX, 0, 0)
                                ..rotateZ(dragX / 1100),
                              width: double.infinity,
                              padding: const EdgeInsets.fromLTRB(
                                18,
                                20,
                                18,
                                18,
                              ),
                              decoration: BoxDecoration(
                                color: const Color(0xFFF0DFBB),
                                borderRadius: BorderRadius.circular(20),
                                border: Border.all(
                                  color: showLeftChoice || showRightChoice
                                      ? const Color(0xFFE5B65C)
                                      : const Color(0xFFC79B55),
                                  width: 2.5,
                                ),
                                boxShadow: const [
                                  BoxShadow(
                                    color: Colors.black54,
                                    blurRadius: 20,
                                    offset: Offset(0, 10),
                                  ),
                                ],
                              ),
                              child: Column(
                                children: [
                                  _SpeakerPortrait(speaker: question.speaker),
                                  const SizedBox(height: 12),
                                  Text(
                                    question.speaker,
                                    style: const TextStyle(
                                      color: Color(0xFF241B13),
                                      fontSize: 20,
                                      fontWeight: FontWeight.w900,
                                    ),
                                  ),
                                  Text(
                                    question.speakerRole,
                                    style: const TextStyle(
                                      color: Color(0xFF7B5A32),
                                      fontSize: 12,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                  const SizedBox(height: 6),
                                  Text(
                                    !answered
                                        ? 'Geser kartu ke kiri atau kanan'
                                        : 'Jawaban: ${question.options[selected ?? 0]}',
                                    textAlign: TextAlign.center,
                                    style: const TextStyle(
                                      color: Color(0xFF6B4A24),
                                      fontSize: 15,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                          if (showLeftChoice)
                            Positioned(
                              left: 12,
                              child: _GlowingChoiceText(
                                prefix: '← A',
                                optionText: leftOption,
                              ),
                            ),
                          if (showRightChoice)
                            Positioned(
                              right: 12,
                              child: _GlowingChoiceText(
                                prefix: 'B →',
                                optionText: rightOption,
                              ),
                            ),
                        ],
                      ),
                      if (answered) ...[
                        const SizedBox(height: 14),
                        Container(
                          width: double.infinity,
                          padding: const EdgeInsets.all(14),
                          decoration: BoxDecoration(
                            color: isCorrect
                                ? const Color(0xFF21483F)
                                : const Color(0xFF54353A),
                            borderRadius: BorderRadius.circular(14),
                            border: Border.all(
                              color: isCorrect
                                  ? const Color(0xFF52C49A)
                                  : const Color(0xFFE27B7B),
                            ),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                isCorrect
                                    ? 'SEAL LOCKED  •  KNOWLEDGE +15'
                                    : isFatal
                                        ? 'FATAL MISSTEP  •  GAME OVER'
                                        : 'SEAL BACKFIRE  •  ENERGY -25',
                                style: const TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w900,
                                  letterSpacing: .8,
                                ),
                              ),
                              const SizedBox(height: 6),
                              Text(
                                question.explanation,
                                style: const TextStyle(
                                  fontSize: 14,
                                  height: 1.45,
                                ),
                              ),
                              const SizedBox(height: 8),
                              Text(
                                isCorrect
                                    ? 'STORY: ${question.clue}'
                                    : (gameOverReason ??
                                        'Mira steadies your stance—watch your remaining Energy!'),
                                style: const TextStyle(
                                  color: Color(0xFFFFE2A1),
                                  fontSize: 13,
                                  fontWeight: FontWeight.bold,
                                  height: 1.35,
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 12),
                        Text(
                          isFatal
                              ? 'Ketuk layar di mana saja untuk melihat hasil'
                              : index == questions.length - 1
                                  ? 'Ketuk layar di mana saja untuk mengambil keputusan region'
                                  : 'Ketuk layar di mana saja untuk lanjut',
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            color: Color(0xFFFFE2A1),
                            fontSize: 13,
                            fontWeight: FontWeight.bold,
                            shadows: [
                              Shadow(
                                color: Color(0xFF06090F),
                                blurRadius: 14,
                              ),
                            ],
                          ),
                        ),
                      ],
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

class _SpeakerPortrait extends StatelessWidget {
  const _SpeakerPortrait({required this.speaker});

  final String speaker;

  @override
  Widget build(BuildContext context) {
    final lower = speaker.toLowerCase();

    if (lower.contains('mira')) {
      return _characterImage(
        assetPath: 'assets/characters/mira.png',
        accent: const Color(0xFFE5B65C),
        fit: BoxFit.cover,
        alignment: Alignment.topCenter,
      );
    }

    if (lower.contains('bram')) {
      return _characterImage(
        assetPath: 'assets/characters/captain_bram.png',
        accent: const Color(0xFF55A5F2),
        fit: BoxFit.cover,
        alignment: Alignment.topCenter,
      );
    }

    if (lower.contains('lyra')) {
      return _characterImage(
        assetPath: 'assets/characters/lyra.png',
        accent: const Color(0xFF52C49A),
        fit: BoxFit.cover,
        alignment: Alignment.topCenter,
      );
    }

    // Other speakers (for example Commander Kael and Princess Elara)
    // keep their existing placeholder icons until their artwork is added.
    final IconData icon;
    final Color accent;
    if (lower.contains('kael')) {
      icon = Icons.hardware;
      accent = const Color(0xFFE5B65C);
    } else {
      icon = Icons.workspace_premium;
      accent = const Color(0xFFFFD98E);
    }

    return Container(
      width: 175,
      height: 185,
      decoration: BoxDecoration(
        color: const Color(0xFF282B36),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: accent.withValues(alpha: .7), width: 2),
      ),
      child: Icon(icon, size: 78, color: accent),
    );
  }

  Widget _characterImage({
    required String assetPath,
    required Color accent,
    required BoxFit fit,
    required Alignment alignment,
  }) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(14),
      child: Container(
        width: 175,
        height: 185,
        decoration: BoxDecoration(
          color: const Color(0xFF282B36),
          border: Border.all(color: accent.withValues(alpha: .7), width: 2),
          borderRadius: BorderRadius.circular(14),
        ),
        child: Image.asset(
          assetPath,
          fit: fit,
          alignment: alignment,
          errorBuilder: (_, __, ___) => Icon(
            Icons.person,
            size: 78,
            color: accent,
          ),
        ),
      ),
    );
  }
}

class _GlowingChoiceText extends StatelessWidget {
  const _GlowingChoiceText({
    required this.prefix,
    required this.optionText,
  });

  final String prefix;
  final String optionText;

  @override
  Widget build(BuildContext context) {
    return IgnorePointer(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            prefix,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 15,
              fontWeight: FontWeight.w900,
              letterSpacing: 1.2,
              shadows: [
                Shadow(color: Colors.black, blurRadius: 12),
                Shadow(color: Color(0xFF06090F), blurRadius: 24),
              ],
            ),
          ),
          const SizedBox(height: 2),
          Text(
            optionText,
            textAlign: TextAlign.center,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 24,
              fontWeight: FontWeight.w900,
              shadows: [
                Shadow(color: Colors.black, blurRadius: 14),
                Shadow(color: Color(0xFF06090F), blurRadius: 28),
                Shadow(color: Colors.black87, blurRadius: 36),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _TopStatBar extends StatelessWidget {
  const _TopStatBar({
    required this.knowledge,
    required this.trust,
    required this.energy,
    required this.progress,
    required this.companions,
  });

  final int knowledge;
  final int trust;
  final int energy;
  final double progress;
  final List<String> companions;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      decoration: BoxDecoration(
        color: const Color(0xFF17243B).withValues(alpha: .95),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: const Color(0x66E5B65C)),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _StatPill(
                icon: Icons.menu_book_outlined,
                value: '$knowledge',
                color: const Color(0xFF55A5F2),
              ),
              _StatPill(
                icon: Icons.favorite_border,
                value: '$trust',
                color: const Color(0xFF52C49A),
              ),
              _StatPill(
                icon: Icons.bolt,
                value: '$energy',
                color: const Color(0xFFE5B65C),
              ),
            ],
          ),
          const SizedBox(height: 6),
          Text(
            'PARTY: ${companions.join(' • ')}',
            style: const TextStyle(
              color: Color(0xFFB9C7DA),
              fontSize: 10,
              letterSpacing: 1,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 6),
          ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: LinearProgressIndicator(
              value: progress,
              minHeight: 5,
              backgroundColor: Colors.white12,
              color: const Color(0xFFE5B65C),
            ),
          ),
        ],
      ),
    );
  }
}

class _StatPill extends StatelessWidget {
  const _StatPill({
    required this.icon,
    required this.value,
    required this.color,
  });

  final IconData icon;
  final String value;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, size: 17, color: color),
        const SizedBox(width: 5),
        Text(
          value,
          style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
        ),
      ],
    );
  }
}