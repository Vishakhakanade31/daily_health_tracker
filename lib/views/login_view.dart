import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intershipapp/controllers/auth_controller.dart';

class LoginView extends StatelessWidget {
  final AuthController controller = Get.find();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: ElevatedButton(
          onPressed: controller.signIn,
          child: Text("Sign in with Google"),
        ),
      ),
    );
  }
}
