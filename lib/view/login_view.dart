import 'package:flutter/material.dart';
import 'package:local_statemanangement/utils/Routes/appRoutes.dart';
import 'package:local_statemanangement/viewmodel/sharedPreviewModel/sharedPref_email_view_model.dart';
import 'package:provider/provider.dart';

class SignInScreen extends StatefulWidget {
  const SignInScreen({super.key});

  @override
  // ignore: library_private_types_in_public_api
  _SignInScreenState createState() => _SignInScreenState();
}

class _SignInScreenState extends State<SignInScreen> {
  final _formKey = GlobalKey<FormState>();

  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(automaticallyImplyLeading: false, title: Text("Sign In")),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                controller: emailController,
                decoration: InputDecoration(labelText: "Email"),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Enter email";
                  }
                  return null;
                },
              ),

              SizedBox(height: 16),

              SizedBox(height: 24),

              ElevatedButton(
                onPressed: () async {
                  // 1. Save the data first
                  await context.read<SharedprefEmailViewModel>().saveUser(
                    emailController.text,
                  );

                  // 2. Then navigate (Check if context is still valid)
                  // Check if the screen is still active before navigating
                  if (!context.mounted) return;

                  Navigator.pushNamedAndRemoveUntil(
                    context,
                    Approutes.homePage,
                    (route) => false,
                  );
                },
                child: Text("Submit"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
