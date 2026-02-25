import 'package:get/get.dart';
import 'package:intershipapp/models/activity_model.dart';
import 'package:intershipapp/serviecs/api_service.dart';

class ActivityController extends GetxController {
  var activities = <ActivityModel>[].obs;
  var isLoading = false.obs;
  int start = 0;

  @override
  void onInit() {
    fetchActivities();
    super.onInit();
  }

  void fetchActivities() async {
    if (isLoading.value) return;
    isLoading.value = true;

    var newData = await ApiService.fetchActivities(start);
    activities.addAll(newData);
    start += 10;

    isLoading.value = false;
  }
}
