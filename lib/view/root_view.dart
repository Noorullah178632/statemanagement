import 'package:flutter/material.dart';
import 'package:local_statemanangement/services/sharedPrefServices/sharedPre_services.dart';
import 'package:local_statemanangement/view/home_view.dart';
import 'package:local_statemanangement/view/login_view.dart';

class RootView extends StatelessWidget {
  const RootView({super.key});

  @override
  Widget build(BuildContext context) {
    return FutureBuilder(
      future: SharedpreServices().getEmail(),
      builder: (context, snapshot) {
        //connection condition
        if (snapshot.connectionState == ConnectionState.waiting) {
          return Scaffold(
            backgroundColor: Colors.white,
            body: Center(child: CircularProgressIndicator(color: Colors.blue)),
          );
        }
        if (snapshot.hasData && snapshot.data != null) {
          return HomeView();
        } else {
          return SignInScreen();
        }
      },
    );
  }
}
