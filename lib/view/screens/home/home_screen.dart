import 'package:flutter/material.dart';
import 'package:tutor_app/view/components/custom_text/custom_text.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(child: CustomText(text: "")),
    );
  }
}
