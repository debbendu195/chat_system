import 'package:flutter/material.dart';
import 'package:tutor_app/view/components/custom_text/custom_text.dart';

import '../../../components/custom_nav_bar/navbar.dart';

class FriendScreen extends StatelessWidget {
  const FriendScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: CustomText(text: "This is Friend Screen"),
      ),
      bottomNavigationBar: NavBar(currentIndex: 1),
    );
  }
}
