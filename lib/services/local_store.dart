import 'package:flutter/material.dart';
import 'package:path_provider/path_provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'db_service.dart';

class LocalStore {
  static final LocalStore _inst = LocalStore._internal();
  static LocalStore inst = LocalStore();
  factory LocalStore() {
    return _inst;
  }

  LocalStore._internal();
  SharedPreferences? prefs;

  final String _theme = 'theme';

  late String pathTemDir, pathAppDocDir;
  Future<void> init() async {
    prefs ??= await SharedPreferences.getInstance();
    final dirTemDir = await getTemporaryDirectory();
    final dirDocDir = await getApplicationDocumentsDirectory();
    pathTemDir = dirTemDir.path;
    pathAppDocDir = dirDocDir.path;
    await DBService.inst.openDB(pathAppDocDir);
    await Future.delayed(Duration(seconds: 3));
  }

  ThemeMode getTheme() {
    final index = prefs?.getInt(_theme);
    if (index == null) {
      return ThemeMode.light;
    }
    return ThemeMode.values[index];
  }

  Future<bool?> setTheme(ThemeMode theme) async {
    return await prefs?.setInt(_theme, theme.index);
  }

}
