import 'package:get/get.dart';
import 'package:tutor_app/view/screens/auth/controller/auth_controller.dart';
import '../../view/screens/friends/controller/friend_request_controller.dart';
import '../../view/screens/profile/controller/profile_controller.dart';

class DependencyInjection extends Bindings {
  @override
  void dependencies() {
    ///==========================Default Custom Controller ==================
    Get.lazyPut(() => AuthController(), fenix: true);
    Get.lazyPut(() => ProfileController(), fenix: true);
    Get.lazyPut(() => FriendRequestController(), fenix: true);
  }
}
