import 'dart:async';

import 'package:get/get.dart';

class TimerController extends GetxController {
  var seconds = 600.obs;
  Timer? timer;

  @override
  void onInit() {
    startTimer();
    super.onInit();
  }

  void startTimer() {
    timer = Timer.periodic(Duration(seconds: 2), (t) {
      if (seconds.value > 0) {
        seconds.value--;
      } else {
        t.cancel();
      }
    });
  }

  void reset() {
    timer?.cancel();
    seconds.value = 600;
    startTimer();
  }
}
