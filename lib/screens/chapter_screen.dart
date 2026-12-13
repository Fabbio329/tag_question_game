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
    final wide = MediaQuery.sizeOf(context).width > 600;

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'CHAPTER SELECTION',
          style: TextStyle(
            fontSize: 14,
            letterSpacing: 1.5,
            fontWeight: FontWeight.bold,
          ),
        ),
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
                  content: const Text(
                    'All unlocked chapters and saved records will be reset.',
                  ),
                  actions: [
                    TextButton(
                      onPressed: () => Navigator.pop(dialogContext, false),
                      child: const Text('CANCEL'),
                    ),
                    FilledButton(
                      onPressed: () => Navigator.pop(dialogContext, true),
                      child: const Text('RESET'),
                    ),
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
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFF1C3049), Color(0xFF101827)],
          ),
        ),
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 720),
            child: FutureBuilder<int>(
              future: _unlockedFuture,
              builder: (context, snapshot) {
                if (!snapshot.hasData) {
                  return const Center(
                    child: CircularProgressIndicator(color: Color(0xFFE5B65C)),
                  );
                }
                final unlocked = snapshot.data!;
                return ListView(
                  padding: const EdgeInsets.all(20),
                  children: [
                    const Text(
                      'THE LOST KINGDOM',
                      style: TextStyle(
                        color: Color(0xFFE5B65C),
                        fontSize: 10,
                        letterSpacing: 2,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 6),
                    const Text(
                      'Choose your chapter',
                      style: TextStyle(
                        fontSize: 25,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      'Chapter unlocked: $unlocked of ${chapters.length}',
                      style: const TextStyle(
                        color: Color(0xFF9EADC3),
                        fontSize: 12,
                      ),
                    ),
                    const SizedBox(height: 14),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(20),
                      child: LinearProgressIndicator(
                        value: unlocked / chapters.length,
                        minHeight: 6,
                        backgroundColor: Colors.white12,
                        color: const Color(0xFFE5B65C),
                      ),
                    ),
                    const SizedBox(height: 20),

                    // KOTAK-KOTAK KECIL BERURUTAN (GRID)
                    GridView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: chapters.length,
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: wide ? 3 : 2,
                        crossAxisSpacing: 12,
                        mainAxisSpacing: 12,
                        childAspectRatio: 1.05,
                      ),
                      itemBuilder: (context, index) {
                        final chapter = chapters[index];
                        final isUnlocked = chapter.number <= unlocked;
                        return _ChapterGridTile(
                          chapter: chapter,
                          unlocked: isUnlocked,
                          onTap: () async {
                            if (isUnlocked) {
                              await Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (_) => GameplayScreen(
                                    chapterNumber: chapter.number,
                                  ),
                                ),
                              );
                              if (mounted) await _refresh();
                            } else {
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                  content: Text(
                                    'Chapter locked. Complete the previous chapter with at least 60% score.',
                                  ),
                                ),
                              );
                            }
                          },
                        );
                      },
                    ),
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

class _ChapterGridTile extends StatelessWidget {
  const _ChapterGridTile({
    required this.chapter,
    required this.unlocked,
    required this.onTap,
  });

  final Chapter chapter;
  final bool unlocked;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: unlocked ? const Color(0xFF1B2A42) : const Color(0xFF142033),
      borderRadius: BorderRadius.circular(16),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: unlocked ? const Color(0x99E5B65C) : Colors.white12,
              width: unlocked ? 1.4 : 1,
            ),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              // Nomor urutan chapter & status kunci
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 3,
                    ),
                    decoration: BoxDecoration(
                      color: unlocked
                          ? const Color(0xFF283C5C)
                          : Colors.white10,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      chapter.number.toString().padLeft(2, '0'),
                      style: TextStyle(
                        color: unlocked
                            ? const Color(0xFFE5B65C)
                            : Colors.white38,
                        fontSize: 11,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                  ),
                  Icon(
                    unlocked ? Icons.play_circle_fill : Icons.lock_outline,
                    size: 18,
                    color: unlocked ? const Color(0xFFE5B65C) : Colors.white30,
                  ),
                ],
              ),

              // Ikon Chapter di tengah kotak
              Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  color: unlocked
                      ? chapter.color.withValues(alpha: .2)
                      : Colors.white10,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(
                  unlocked ? chapter.icon : Icons.lock,
                  color: unlocked ? chapter.color : Colors.white30,
                  size: 26,
                ),
              ),

              // Judul & level ringkas di bawah kotak
              Column(
                children: [
                  Text(
                    chapter.title,
                    textAlign: TextAlign.center,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                      height: 1.2,
                      color: unlocked ? Colors.white : Colors.white54,
                    ),
                  ),
                  const SizedBox(height: 3),
                  Text(
                    chapter.level,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: 9,
                      letterSpacing: .8,
                      fontWeight: FontWeight.bold,
                      color: unlocked
                          ? const Color(0xFF9EADC3)
                          : Colors.white30,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}