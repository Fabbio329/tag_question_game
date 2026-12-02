import 'package:shared_preferences/shared_preferences.dart';

class ProgressService {
  static const _unlockedKey = 'tag_quest_unlocked_chapter';
  static const _knowledgeKey = 'tag_quest_best_knowledge';
  static const _completedKey = 'tag_quest_completed_chapters';

  static Future<int> unlockedChapter() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getInt(_unlockedKey) ?? 1;
  }

  static Future<int> bestKnowledge() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getInt(_knowledgeKey) ?? 0;
  }

  static Future<List<int>> completedChapters() async {
    final prefs = await SharedPreferences.getInstance();
    return (prefs.getStringList(_completedKey) ?? <String>[])
        .map((value) => int.tryParse(value) ?? 0)
        .where((value) => value > 0)
        .toList();
  }

  static Future<void> completeChapter({
    required int chapter,
    required int knowledge,
  }) async {
    final prefs = await SharedPreferences.getInstance();
    final currentUnlocked = prefs.getInt(_unlockedKey) ?? 1;
    final currentBest = prefs.getInt(_knowledgeKey) ?? 0;
    final completed = prefs.getStringList(_completedKey) ?? <String>[];

    if (!completed.contains('$chapter')) completed.add('$chapter');
    await prefs.setStringList(_completedKey, completed);
    await prefs.setInt(_knowledgeKey, knowledge > currentBest ? knowledge : currentBest);

    // Unlock the next chapter, but never reduce existing progress.
    final nextUnlocked = chapter < 6 ? chapter + 1 : 6;
    if (nextUnlocked > currentUnlocked) {
      await prefs.setInt(_unlockedKey, nextUnlocked);
    } else if (!prefs.containsKey(_unlockedKey)) {
      await prefs.setInt(_unlockedKey, currentUnlocked);
    }
  }

  static Future<void> resetProgress() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_unlockedKey);
    await prefs.remove(_knowledgeKey);
    await prefs.remove(_completedKey);
  }
}
