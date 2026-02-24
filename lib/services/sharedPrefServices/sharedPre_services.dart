import 'package:shared_preferences/shared_preferences.dart';

class SharedpreServices {
  //set function
  Future<void> saveEmail(String email) async {
    final pref = await SharedPreferences.getInstance();
    await pref.setString("email", email);
  }

  //get function
  Future<String?> getEmail() async {
    final pref = await SharedPreferences.getInstance();
    return pref.getString("email");
  }
}
