// lib/services/progress_service.dart
import 'package:shared_preferences/shared_preferences.dart';

class ProgressService {
  static const _unlockedKey = 'tag_quest_unlocked_chapter';
  static const _knowledgeKey = 'tag_quest_best_knowledge';
  static const _completedKey = 'tag_quest_completed_chapters';
  static const _nameKey = 'tag_quest_player_name';
  static const _attemptsKey = 'tag_quest_total_attempts';
  static const _correctKey = 'tag_quest_total_correct';
  static const _playedKey = 'tag_quest_total_played';
  static const _bestPrefix = 'tag_quest_best_score_';

  static Future<int> unlockedChapter() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getInt(_unlockedKey) ?? 1;
  }

  static Future<int> bestKnowledge() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getInt(_knowledgeKey) ?? 0;
  }

  static Future<String> playerName() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_nameKey) ?? 'Explorer';
  }

  static Future<void> setPlayerName(String name) async {
    final prefs = await SharedPreferences.getInstance();
    final clean = name.trim();
    await prefs.setString(_nameKey, clean.isEmpty ? 'Explorer' : clean);
  }

  static Future<int> totalAttempts() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getInt(_attemptsKey) ?? 0;
  }

  static Future<int> totalCorrect() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getInt(_correctKey) ?? 0;
  }

  static Future<int> totalPlayed() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getInt(_playedKey) ?? 0;
  }

  static Future<int> bestScore(int chapter) async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getInt('$_bestPrefix$chapter') ?? 0;
  }

  static Future<List<int>> completedChapters() async {
    final prefs = await SharedPreferences.getInstance();
    return (prefs.getStringList(_completedKey) ?? <String>[])
        .map((value) => int.tryParse(value) ?? 0)
        .where((value) => value > 0)
        .toList();
  }

  static Future<void> recordAttempt({
    required int chapter,
    required int correct,
    required int total,
    required int score,
  }) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(_attemptsKey, (prefs.getInt(_attemptsKey) ?? 0) + total);
    await prefs.setInt(_correctKey, (prefs.getInt(_correctKey) ?? 0) + correct);
    await prefs.setInt(_playedKey, (prefs.getInt(_playedKey) ?? 0) + 1);
    final oldBest = prefs.getInt('$_bestPrefix$chapter') ?? 0;
    if (score > oldBest) await prefs.setInt('$_bestPrefix$chapter', score);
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
    await prefs.setInt(
      _knowledgeKey,
      knowledge > currentBest ? knowledge : currentBest,
    );

    final nextUnlocked = chapter < 6 ? chapter + 1 : 6;
    if (nextUnlocked > currentUnlocked) {
      await prefs.setInt(_unlockedKey, nextUnlocked);
    }
  }

  static Future<void> resetProgress() async {
    final prefs = await SharedPreferences.getInstance();
    for (final key in prefs
        .getKeys()
        .where((key) => key.startsWith('tag_quest_'))
        .toList()) {
      await prefs.remove(key);
    }
  }
}