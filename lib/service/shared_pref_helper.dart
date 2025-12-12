import 'package:shared_preferences/shared_preferences.dart';

class SharedPrefHelper {
  void setLoginStatus() async {
    SharedPreferences preferences = await SharedPreferences.getInstance();
    await preferences.setBool("isLogin", true);
  }

  Future<bool> getLogoinStatus() async {
    SharedPreferences preferences = await SharedPreferences.getInstance();
    return preferences.getBool("isLogin") ?? false;
  }
}
