import 'package:flutter/material.dart';
import 'package:local_statemanangement/utils/Routes/appRoutes.dart';
import 'package:local_statemanangement/view/home_view.dart';
import 'package:local_statemanangement/view/login_view.dart';
import 'package:local_statemanangement/view/root_view.dart';

class RoutesGenerators {
  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case Approutes.authLogic:
        return MaterialPageRoute(builder: (_) => RootView());
      //1
      case Approutes.signin:
        return MaterialPageRoute(builder: (_) => SignInScreen());

      //2
      case Approutes.homePage:
        return MaterialPageRoute(builder: (_) => HomeView());
      // if route didn't found
      default:
        return MaterialPageRoute(
          builder: (_) => Scaffold(body: Center(child: Text("No Route Found"))),
        );
    }
  }
}
