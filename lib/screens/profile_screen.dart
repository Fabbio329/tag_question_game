import 'package:flutter/material.dart';
import '../data/game_data.dart';
import '../services/progress_service.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  late Future<_ProfileData> _data;

  @override
  void initState() {
    super.initState();
    _load();
  }

  void _load() {
    _data = _readData();
  }

  Future<_ProfileData> _readData() async {
    final values = await Future.wait([
      ProgressService.playerName(),
      ProgressService.unlockedChapter(),
      ProgressService.completedChapters(),
      ProgressService.totalPlayed(),
      ProgressService.totalAttempts(),
      ProgressService.totalCorrect(),
      ProgressService.bestKnowledge(),
    ]);
    final bestScores = <int, int>{};
    for (var i = 1; i <= 6; i++) {
      bestScores[i] = await ProgressService.bestScore(i);
    }
    return _ProfileData(
      name: values[0] as String,
      unlocked: values[1] as int,
      completed: values[2] as List<int>,
      played: values[3] as int,
      attempts: values[4] as int,
      correct: values[5] as int,
      bestKnowledge: values[6] as int,
      bestScores: bestScores,
    );
  }

  Future<void> _editName(String current) async {
    final controller = TextEditingController(text: current);
    final name = await showDialog<String>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Explorer name'),
        content: TextField(
          controller: controller,
          maxLength: 18,
          autofocus: true,
          decoration: const InputDecoration(hintText: 'Enter your name'),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('CANCEL'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, controller.text),
            child: const Text('SAVE'),
          ),
        ],
      ),
    );
    if (name != null) {
      await ProgressService.setPlayerName(name);
      if (mounted) setState(_load);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'EXPLORER PROFILE',
          style: TextStyle(fontSize: 13, letterSpacing: 1.4),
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
        child: FutureBuilder<_ProfileData>(
          future: _data,
          builder: (context, snapshot) {
            if (!snapshot.hasData) {
              return const Center(
                child: CircularProgressIndicator(color: Color(0xFFE5B65C)),
              );
            }
            final data = snapshot.data!;
            final accuracy = data.attempts == 0
                ? 0
                : (data.correct / data.attempts * 100).round();
            final achievements = <_Achievement>[
              _Achievement(
                'First Steps',
                'Complete your first chapter.',
                Icons.flag_outlined,
                data.completed.isNotEmpty,
              ),
              _Achievement(
                'Forest Wanderer',
                'Complete three chapters.',
                Icons.forest_outlined,
                data.completed.length >= 3,
              ),
              _Achievement(
                'Legendary Explorer',
                'Complete all six chapters.',
                Icons.workspace_premium_outlined,
                data.completed.length >= 6,
              ),
              _Achievement(
                'Quick Learner',
                'Answer 10 questions correctly.',
                Icons.school_outlined,
                data.correct >= 10,
              ),
              _Achievement(
                'Perfect Mind',
                'Get a 100% chapter score.',
                Icons.stars_outlined,
                data.bestScores.values.any((score) => score == 100),
              ),
              _Achievement(
                'Persistent Hero',
                'Play five chapter attempts.',
                Icons.military_tech_outlined,
                data.played >= 5,
              ),
              _Achievement(
                'Guardian of Grammar',
                'Complete the final chapter.',
                Icons.shield_outlined,
                data.completed.contains(6),
              ),
            ];
            return Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 760),
                child: ListView(
                  padding: const EdgeInsets.all(20),
                  children: [
                    Container(
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        color: const Color(0xFF17243B),
                        borderRadius: BorderRadius.circular(18),
                        border: Border.all(color: const Color(0x99E5B65C)),
                      ),
                      child: Row(
                        children: [
                          Container(
                            width: 66,
                            height: 66,
                            decoration: BoxDecoration(
                              color: const Color(0xFF3A4D66),
                              borderRadius: BorderRadius.circular(18),
                            ),
                            child: const Icon(
                              Icons.person,
                              size: 38,
                              color: Color(0xFFFFD98E),
                            ),
                          ),
                          const SizedBox(width: 15),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Text(
                                  'YOUR ADVENTURER',
                                  style: TextStyle(
                                    color: Color(0xFFE5B65C),
                                    fontSize: 9,
                                    letterSpacing: 1.5,
                                  ),
                                ),
                                const SizedBox(height: 5),
                                Text(
                                  data.name,
                                  style: const TextStyle(
                                    fontSize: 22,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                Text(
                                  'Chapter ${data.unlocked} unlocked',
                                  style: const TextStyle(
                                    color: Color(0xFFB9C7DA),
                                    fontSize: 11,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          IconButton(
                            tooltip: 'Edit name',
                            onPressed: () => _editName(data.name),
                            icon: const Icon(
                              Icons.edit_outlined,
                              color: Color(0xFFE5B65C),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 20),
                    const Text(
                      'YOUR JOURNEY',
                      style: TextStyle(
                        color: Color(0xFFE5B65C),
                        fontSize: 11,
                        letterSpacing: 1.5,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 10),
                    GridView.count(
                      crossAxisCount:
                          MediaQuery.sizeOf(context).width > 560 ? 4 : 2,
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      mainAxisSpacing: 9,
                      crossAxisSpacing: 9,
                      childAspectRatio: 1.6,
                      children: [
                        _StatCard(
                          label: 'CHAPTERS',
                          value: '${data.completed.length}/6',
                          icon: Icons.map_outlined,
                        ),
                        _StatCard(
                          label: 'GAMES PLAYED',
                          value: '${data.played}',
                          icon: Icons.sports_esports_outlined,
                        ),
                        _StatCard(
                          label: 'CORRECT',
                          value: '${data.correct}',
                          icon: Icons.check_circle_outline,
                        ),
                        _StatCard(
                          label: 'ACCURACY',
                          value: '$accuracy%',
                          icon: Icons.track_changes_outlined,
                        ),
                      ],
                    ),
                    const SizedBox(height: 22),
                    const Text(
                      'CHAPTER RECORDS',
                      style: TextStyle(
                        color: Color(0xFFE5B65C),
                        fontSize: 11,
                        letterSpacing: 1.5,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 9),
                    ...chapters.map((chapter) {
                      final best = data.bestScores[chapter.number] ?? 0;
                      final completed = data.completed.contains(chapter.number);
                      final stars = best >= 90
                          ? 3
                          : best >= 75
                              ? 2
                              : best >= 60
                                  ? 1
                                  : 0;
                      return Container(
                        margin: const EdgeInsets.only(bottom: 7),
                        padding: const EdgeInsets.symmetric(
                          horizontal: 13,
                          vertical: 11,
                        ),
                        decoration: BoxDecoration(
                          color: const Color(0xFF17243B),
                          borderRadius: BorderRadius.circular(11),
                        ),
                        child: Row(
                          children: [
                            Icon(
                              completed
                                  ? Icons.check_circle
                                  : Icons.circle_outlined,
                              color: completed
                                  ? const Color(0xFF62C99F)
                                  : Colors.white30,
                              size: 19,
                            ),
                            const SizedBox(width: 10),
                            Expanded(
                              child: Text(
                                chapter.title,
                                style: const TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                            Text(
                              best == 0 ? '—' : '$best%',
                              style: const TextStyle(
                                color: Color(0xFFFFD98E),
                                fontWeight: FontWeight.bold,
                                fontSize: 12,
                              ),
                            ),
                            const SizedBox(width: 8),
                            Row(
                              children: List.generate(
                                3,
                                (i) => Icon(
                                  Icons.star,
                                  size: 13,
                                  color: i < stars
                                      ? const Color(0xFFE5B65C)
                                      : Colors.white24,
                                ),
                              ),
                            ),
                          ],
                        ),
                      );
                    }),
                    const SizedBox(height: 20),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          'ACHIEVEMENTS',
                          style: TextStyle(
                            color: Color(0xFFE5B65C),
                            fontSize: 11,
                            letterSpacing: 1.5,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          '${achievements.where((a) => a.unlocked).length}/${achievements.length} unlocked',
                          style: const TextStyle(
                            color: Color(0xFF9EADC3),
                            fontSize: 10,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    GridView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: achievements.length,
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount:
                            MediaQuery.sizeOf(context).width > 560 ? 3 : 2,
                        crossAxisSpacing: 9,
                        mainAxisSpacing: 9,
                        childAspectRatio: 1.25,
                      ),
                      itemBuilder: (context, index) =>
                          _AchievementCard(item: achievements[index]),
                    ),
                    const SizedBox(height: 20),
                    Text(
                      'Best Knowledge: ${data.bestKnowledge}/100',
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        color: Color(0xFF9EADC3),
                        fontSize: 11,
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

class _ProfileData {
  const _ProfileData({
    required this.name,
    required this.unlocked,
    required this.completed,
    required this.played,
    required this.attempts,
    required this.correct,
    required this.bestKnowledge,
    required this.bestScores,
  });
  final String name;
  final int unlocked, played, attempts, correct, bestKnowledge;
  final List<int> completed;
  final Map<int, int> bestScores;
}

class _Achievement {
  const _Achievement(this.title, this.description, this.icon, this.unlocked);
  final String title, description;
  final IconData icon;
  final bool unlocked;
}

class _StatCard extends StatelessWidget {
  const _StatCard({
    required this.label,
    required this.value,
    required this.icon,
  });
  final String label, value;
  final IconData icon;
  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.all(11),
    decoration: BoxDecoration(
      color: const Color(0xFF17243B),
      borderRadius: BorderRadius.circular(12),
      border: Border.all(color: Colors.white12),
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(icon, color: const Color(0xFFE5B65C), size: 18),
        const SizedBox(height: 5),
        Text(
          value,
          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        Text(
          label,
          style: const TextStyle(
            fontSize: 8,
            color: Color(0xFF9EADC3),
            letterSpacing: .5,
          ),
        ),
      ],
    ),
  );
}

class _AchievementCard extends StatelessWidget {
  const _AchievementCard({required this.item});
  final _Achievement item;
  @override
  Widget build(BuildContext context) => Opacity(
    opacity: item.unlocked ? 1 : .45,
    child: Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: const Color(0xFF17243B),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: item.unlocked ? const Color(0x99E5B65C) : Colors.white12,
        ),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            item.unlocked ? item.icon : Icons.lock_outline,
            size: 27,
            color: const Color(0xFFE5B65C),
          ),
          const SizedBox(height: 7),
          Text(
            item.title,
            textAlign: TextAlign.center,
            style: const TextStyle(fontSize: 11, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 4),
          Text(
            item.description,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 9,
              height: 1.3,
              color: Color(0xFFB9C7DA),
            ),
          ),
        ],
      ),
    ),
  );
}