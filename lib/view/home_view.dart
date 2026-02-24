import 'package:flutter/material.dart';
import 'package:local_statemanangement/viewmodel/sharedPreviewModel/sharedPref_email_view_model.dart';
import 'package:provider/provider.dart';

class HomeView extends StatefulWidget {
  const HomeView({super.key});

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Home page"), centerTitle: true),
      body: ChangeNotifierProvider<SharedprefEmailViewModel>(
        create: (_) => SharedprefEmailViewModel()..getUser(),
        child: Center(
          child: Column(
            children: [
              Consumer<SharedprefEmailViewModel>(
                builder: (context, vm, child) {
                  return Text(vm.email ?? "No Email Saved");
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
