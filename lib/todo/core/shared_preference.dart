import 'package:demo/todo/core/constants/constants.dart';
import 'package:shared_preferences/shared_preferences.dart';

class Preference {
  Preference._internal();

  static final Preference _instance = Preference._internal();

  factory Preference() => _instance;
  late SharedPreferences _prefs;

  Future<void> init() async {
    _prefs = await SharedPreferences.getInstance();
  }

  void setString(String list) {
    _prefs.setString(Constants.TODOLISTKEY, list);
  }

  String? getString() {
    return _prefs.getString(Constants.TODOLISTKEY);
  }
}
