import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/activity_controller.dart';

class ActivityView extends StatelessWidget {
  final ActivityController controller = Get.put(ActivityController());

  final ScrollController scrollController = ScrollController();

  @override
  Widget build(BuildContext context) {
    scrollController.addListener(() {
      if (scrollController.position.pixels ==
          scrollController.position.maxScrollExtent) {
        controller.fetchActivities();
      }
    });

    return Scaffold(
      appBar: AppBar(title: Text("Activity Logs")),
      body: Obx(
        () => ListView.builder(
          controller: scrollController,
          itemCount: controller.activities.length,
          itemBuilder: (context, index) {
            final activity = controller.activities[index];
            return ListTile(title: Text(activity.title));
          },
        ),
      ),
    );
  }
}
