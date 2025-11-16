import 'package:shared_preferences/shared_preferences.dart';

/// Helper para gerenciar preferência de modo de persistência.
/// 
/// Armazena se a aplicação deve usar Firebase ou Hive para persistência.
class PersistenceHelper {
  static const String _key = 'useFirebase';

  /// Define se deve usar Firebase (true) ou Hive (false).
  static Future<void> setUseFirebase(bool value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_key, value);
  }

  /// Retorna o modo de persistência atual.
  /// Retorna false (Hive) por padrão.
  static Future<bool> getUseFirebase() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(_key) ?? false;
  }
}
