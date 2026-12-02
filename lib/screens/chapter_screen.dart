import 'package:flutter/material.dart';
import '../data/game_data.dart';
import 'gameplay_screen.dart';

class ChapterScreen extends StatelessWidget {
  const ChapterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('CHAPTER SELECTION', style: TextStyle(fontSize: 14, letterSpacing: 1.5, fontWeight: FontWeight.bold)), backgroundColor: const Color(0xFF101827)),
      body: Container(
        decoration: const BoxDecoration(gradient: LinearGradient(begin: Alignment.topCenter, end: Alignment.bottomCenter, colors: [Color(0xFF1C3049), Color(0xFF101827)])),
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 850),
            child: ListView(
              padding: const EdgeInsets.all(20),
              children: [
                const Text('THE LOST KINGDOM', style: TextStyle(color: Color(0xFFE5B65C), fontSize: 10, letterSpacing: 2, fontWeight: FontWeight.bold)),
                const SizedBox(height: 7),
                const Text('Choose your chapter', style: TextStyle(fontSize: 27, fontWeight: FontWeight.w800)),
                const SizedBox(height: 7),
                const Text('Complete each chapter to continue your adventure.', style: TextStyle(color: Color(0xFF9EADC3))),
                const SizedBox(height: 22),
                ...chapters.map((chapter) => Padding(
                  padding: const EdgeInsets.only(bottom: 13),
                  child: _ChapterCard(chapter: chapter, onTap: () {
                    if (chapter.unlocked) {
                      Navigator.push(context, MaterialPageRoute(builder: (_) => const GameplayScreen()));
                    } else {
                      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('This chapter is locked. Complete the previous chapter first.')));
                    }
                  }),
                )),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _ChapterCard extends StatelessWidget {
  const _ChapterCard({required this.chapter, required this.onTap});
  final Chapter chapter;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final locked = !chapter.unlocked;
    return Material(
      color: const Color(0xFF1B2A42),
      borderRadius: BorderRadius.circular(16),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Container(
          padding: const EdgeInsets.all(15),
          decoration: BoxDecoration(borderRadius: BorderRadius.circular(16), border: Border.all(color: locked ? Colors.white12 : const Color(0x99E5B65C))),
          child: Row(children: [
            Container(width: 56, height: 62, decoration: BoxDecoration(color: chapter.color.withOpacity(.18), borderRadius: BorderRadius.circular(12)), child: Icon(locked ? Icons.lock_outline : chapter.icon, color: locked ? Colors.white30 : chapter.color, size: 28)),
            const SizedBox(width: 14),
            Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text('CHAPTER ${chapter.number.toString().padLeft(2, '0')} • ${chapter.level}', style: const TextStyle(color: Color(0xFFE5B65C), fontSize: 9, letterSpacing: 1.1, fontWeight: FontWeight.bold)),
              const SizedBox(height: 5),
              Text(chapter.title, style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: locked ? Colors.white54 : Colors.white)),
              const SizedBox(height: 4),
              Text(chapter.subtitle, style: const TextStyle(color: Color(0xFF9EADC3), fontSize: 11), maxLines: 2, overflow: TextOverflow.ellipsis),
              const SizedBox(height: 7),
              Text('${chapter.questions} challenges', style: const TextStyle(color: Colors.white54, fontSize: 10)),
            ])),
            const SizedBox(width: 8),
            Icon(locked ? Icons.lock : Icons.play_circle_fill, color: locked ? Colors.white30 : const Color(0xFFE5B65C), size: 23),
          ]),
        ),
      ),
    );
  }
}
