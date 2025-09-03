import 'package:get/get.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';

class GetSounds extends GetxController {
  RxBool isPlay = true.obs;

  void playPause(RxBool s) {
    if (isPlay == true.obs) {
      isPlay = false.obs;
    } else {
      isPlay = true.obs;
    }
  }
}
