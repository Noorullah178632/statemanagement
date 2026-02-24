import 'package:flutter/material.dart';
import 'package:local_statemanangement/utils/Routes/appRoutes.dart';
import 'package:local_statemanangement/utils/Routes/routes_generators.dart';

void main() async {
  //initialize flutter
  WidgetsFlutterBinding.ensureInitialized();

  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      initialRoute: Approutes.authLogic,
      onGenerateRoute: RoutesGenerators.generateRoute,
      title: 'Flutter Demo',
      theme: ThemeData(colorScheme: .fromSeed(seedColor: Colors.deepPurple)),
    );
  }
}
