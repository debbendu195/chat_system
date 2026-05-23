import 'package:get/get.dart';

class FriendRequestController extends GetxController {
  var currentIndex = 0.obs;

  final List<String> tabNames = const ['Received (1)', 'Sent (0)'];
}