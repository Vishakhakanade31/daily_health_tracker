import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/auth_controller.dart';
import '../controllers/timer_controller.dart';
import '../routes/app_routes.dart';

class DashboardView extends StatelessWidget {
  final AuthController auth = Get.find();
  final TimerController timer = Get.put(TimerController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Dashboard"),
        actions: [
          IconButton(
            onPressed: () {
              Get.changeThemeMode(
                Get.isDarkMode ? ThemeMode.light : ThemeMode.dark,
              );
            },
            icon: Icon(Icons.brightness_6),
          ),
          IconButton(onPressed: auth.signOut, icon: Icon(Icons.logout)),
        ],
      ),
      body: Center(
        child: Obx(
          () => auth.user.value == null
              ? Text("Please Login")
              : Column(
                  children: [
                    SizedBox(height: 20),
                    CircleAvatar(
                      radius: 40,
                      backgroundImage: NetworkImage(
                        auth.user.value!.photoURL ?? "",
                      ),
                    ),
                    Text(auth.user.value!.displayName ?? ""),
                    Text(auth.user.value!.email.toString()),
                    SizedBox(height: 20),
                    Text("Next walk in: ${timer.seconds.value}s"),
                    ElevatedButton(
                      onPressed: timer.reset,
                      child: Text("Reset Timer"),
                    ),
                    ElevatedButton(
                      onPressed: () => Get.toNamed(Routes.activity),
                      child: Text("Activity Logs"),
                    ),
                    ElevatedButton(
                      onPressed: () => Get.toNamed(Routes.graph),
                      child: Text("View Graph"),
                    ),
                  ],
                ),
        ),
      ),
    );
  }
}
