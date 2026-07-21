import 'package:shared_preferences/shared_preferences.dart';

//! Singleton design pattern
class PrefrancesManeger {
  static final PrefrancesManeger _instance = PrefrancesManeger._internal();

  factory PrefrancesManeger() {
    return _instance;
  }

  PrefrancesManeger._internal();

  late final SharedPreferences _Preferences;

  init() async {
    _Preferences = await SharedPreferences.getInstance();
  }

  //Set
  Future<bool> setString(String key, String value) async {
    return await _Preferences.setString(key, value);
  }

  Future<bool> setBool(String key, bool value) async {
    return await _Preferences.setBool(key, value);
  }

  Future<bool> setDouble(String key, double value) async {
    return await _Preferences.setDouble(key, value);
  }

  Future<bool> setInt(String key, int value) async {
    return await _Preferences.setInt(key, value);
  }

  Future<bool> setStringList(String key, List<String> value) async {
    return await _Preferences.setStringList(key, value);
  }

  //Get
  String? getString(key) {
    return _Preferences.getString(key);
  }

  bool? getBool(String key) {
    return _Preferences.getBool(key);
  }

  double? getDouble(String key) {
    return _Preferences.getDouble(key);
  }

  int? getInt(String key) {
    return _Preferences.getInt(key);
  }

  List<String>? getStringList(String key) {
    return _Preferences.getStringList(key);
  }

  //delete
  remove(String key) async {
    await _Preferences.remove(key);
  }

  clear() async {
    await _Preferences.clear();
  }
}
