
import 'package:shared_preferences/shared_preferences.dart';

class ScoreStorage {
  static Future<void> saveHighScore(
    String category,
    int score,
  ) async {
    final prefs = await SharedPreferences.getInstance();

    final key = 'high_score_$category';
    final oldScore = prefs.getInt(key) ?? 0;

    if (score > oldScore) {
      await prefs.setInt(key, score);
    }
  }

  static Future<int> getHighScore(String category) async {
    final prefs = await SharedPreferences.getInstance();

    return prefs.getInt('high_score_$category') ?? 0;
  }
}
