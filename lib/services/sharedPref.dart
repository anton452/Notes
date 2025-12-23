import 'package:shared_preferences/shared_preferences.dart';

// Для темы
Future<void> saveThemeToSharedPref(String theme) async {
  final prefs = await SharedPreferences.getInstance();
  await prefs.setString('theme', theme);
}

Future<String> getThemeFromSharedPref() async {
  final prefs = await SharedPreferences.getInstance();
  return prefs.getString('theme') ?? 'light';
}

// Для заметок
Future<void> saveNotesToSharedPref(List<String> notes) async {
  final prefs = await SharedPreferences.getInstance();
  await prefs.setStringList('notes', notes);
}

Future<List<String>> getNotesFromSharedPref() async {
  final prefs = await SharedPreferences.getInstance();
  return prefs.getStringList('notes') ?? [];
}
