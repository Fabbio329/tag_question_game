import 'package:flutter/material.dart';
import '../data/game_data.dart';
import '../services/progress_service.dart';
import 'gameplay_screen.dart';

class ChapterScreen extends StatefulWidget {
  const ChapterScreen({super.key});

  @override
  State<ChapterScreen> createState() => _ChapterScreenState();
}

class _ChapterScreenState extends State<ChapterScreen> {
  late Future<int> _unlockedFuture;

  @override
  void initState() {
    super.initState();
    _unlockedFuture = ProgressService.unlockedChapter();
  }

  Future<void> _refresh() async {
    setState(() => _unlockedFuture = ProgressService.unlockedChapter());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('CHAPTER SELECTION', style: TextStyle(fontSize: 14, letterSpacing: 1.5, fontWeight: FontWeight.bold)),
        backgroundColor: const Color(0xFF101827),
        actions: [
          IconButton(
            tooltip: 'Reset saved progress',
            icon: const Icon(Icons.restart_alt),
            onPressed: () async {
              final confirm = await showDialog<bool>(
                context: context,
                builder: (dialogContext) => AlertDialog(
                  title: const Text('Reset progress?'),
                  content: const Text('All unlocked chapters and saved records will be reset.'),
                  actions: [
                    TextButton(onPressed: () => Navigator.pop(dialogContext, false), child: const Text('CANCEL')),
                    FilledButton(onPressed: () => Navigator.pop(dialogContext, true), child: const Text('RESET')),
                  ],
                ),
              );
              if (confirm == true) {
                await ProgressService.resetProgress();
                await _refresh();
              }
            },
          ),
        ],
      ),
      body: Container(
        decoration: const BoxDecoration(gradient: LinearGradient(begin: Alignment.topCenter, end: Alignment.bottomCenter, colors: [Color(0xFF1C3049), Color(0xFF101827)])),
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 850),
            child: FutureBuilder<int>(
              future: _unlockedFuture,
              builder: (context, snapshot) {
                if (!snapshot.hasData) return const Center(child: CircularProgressIndicator(color: Color(0xFFE5B65C)));
                final unlocked = snapshot.data!;
                return ListView(
                  padding: const EdgeInsets.all(20),
                  children: [
                    const Text('THE LOST KINGDOM', style: TextStyle(color: Color(0xFFE5B65C), fontSize: 10, letterSpacing: 2, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 7),
                    const Text('Choose your chapter', style: TextStyle(fontSize: 27, fontWeight: FontWeight.w800)),
                    const SizedBox(height: 7),
                    Text('Chapter unlocked: $unlocked of 6', style: const TextStyle(color: Color(0xFF9EADC3))),
                    const SizedBox(height: 18),
                    ClipRRect(borderRadius: BorderRadius.circular(20), child: LinearProgressIndicator(value: unlocked / 6, minHeight: 6, backgroundColor: Colors.white12, color: const Color(0xFFE5B65C))),
                    const SizedBox(height: 22),
                    ...chapters.map((chapter) {
                      final isUnlocked = chapter.number <= unlocked;
                      return Padding(
                        padding: const EdgeInsets.only(bottom: 13),
                        child: _ChapterCard(
                          chapter: chapter,
                          unlocked: isUnlocked,
                          onTap: () {
                            if (isUnlocked) {
                              Navigator.push(context, MaterialPageRoute(builder: (_) => GameplayScreen(chapterNumber: chapter.number)));
                            } else {
                              ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Chapter locked. Complete the previous chapter with at least 60% score.')));
                            }
                          },
                        ),
                      );
                    }),
                  ],
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}

class _ChapterCard extends StatelessWidget {
  const _ChapterCard({required this.chapter, required this.unlocked, required this.onTap});
  final Chapter chapter;
  final bool unlocked;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: const Color(0xFF1B2A42),
      borderRadius: BorderRadius.circular(16),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Container(
          padding: const EdgeInsets.all(15),
          decoration: BoxDecoration(borderRadius: BorderRadius.circular(16), border: Border.all(color: unlocked ? const Color(0x99E5B65C) : Colors.white12)),
          child: Row(children: [
            Container(width: 56, height: 62, decoration: BoxDecoration(color: chapter.color.withOpacity(.18), borderRadius: BorderRadius.circular(12)), child: Icon(unlocked ? chapter.icon : Icons.lock_outline, color: unlocked ? chapter.color : Colors.white30, size: 28)),
            const SizedBox(width: 14),
            Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text('CHAPTER ${chapter.number.toString().padLeft(2, '0')} • ${chapter.level}', style: const TextStyle(color: Color(0xFFE5B65C), fontSize: 9, letterSpacing: 1.1, fontWeight: FontWeight.bold)),
              const SizedBox(height: 5),
              Text(chapter.title, style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: unlocked ? Colors.white : Colors.white54)),
              const SizedBox(height: 4),
              Text(chapter.subtitle, style: const TextStyle(color: Color(0xFF9EADC3), fontSize: 11), maxLines: 2, overflow: TextOverflow.ellipsis),
              const SizedBox(height: 7),
              Text('${chapter.questions} challenges', style: const TextStyle(color: Colors.white54, fontSize: 10)),
            ])),
            const SizedBox(width: 8),
            Icon(unlocked ? Icons.play_circle_fill : Icons.lock, color: unlocked ? const Color(0xFFE5B65C) : Colors.white30, size: 23),
          ]),
        ),
      ),
    );
  }
}
