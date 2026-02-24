import 'package:flutter/material.dart';
import 'package:local_statemanangement/services/sharedPrefServices/sharedPre_services.dart';

class SharedprefEmailViewModel extends ChangeNotifier {
  //instance of shared preference
  final SharedpreServices _services = SharedpreServices();
  // set email
  String? _email;
  String? get email => _email;

  //save user
  Future<String?> saveUser(String email) async {
    await _services.saveEmail(email);
    return null;
  }

  //get user
  Future<String?> getUser() async {
    _email = await _services.getEmail();
    notifyListeners();
    return _email;
  }
}
