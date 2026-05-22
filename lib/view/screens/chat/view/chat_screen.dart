import 'package:flutter/material.dart';
import 'package:tutor_app/view/components/custom_nav_bar/navbar.dart';
import 'package:tutor_app/view/components/custom_text/custom_text.dart';

class ChatScreen extends StatelessWidget {
  const ChatScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: CustomText(text: "This is Home Screen"),
      ),
      bottomNavigationBar: NavBar(currentIndex: 0),
    );
  }
}
