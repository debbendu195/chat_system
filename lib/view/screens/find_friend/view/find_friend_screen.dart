import 'package:flutter/material.dart';

import '../../../components/custom_nav_bar/navbar.dart';
import '../../../components/custom_text/custom_text.dart';

class FindFriendScreen extends StatelessWidget {
  const FindFriendScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: CustomText(text: "This is Find Friend Screen"),
      ),
      bottomNavigationBar: NavBar(currentIndex: 2),
    );
  }
}
