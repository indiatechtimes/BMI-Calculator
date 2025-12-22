import 'package:bmi/Home.dart';
import 'package:flutter/material.dart';
import 'package:animated_text_kit/animated_text_kit.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

// ignore: camel_case_types
class splashScreen extends StatelessWidget {
  const splashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Get.off(Home());
        },
        child: const Icon(Icons.navigate_next_outlined),
      ),
      backgroundColor: Colors.cyan,
      body: Center(
        child: AnimatedTextKit(
          animatedTexts: [
            WavyAnimatedText("Welcome",
                textStyle: const TextStyle(color: Colors.white, fontSize: 30)),
          ],
          onFinished: () {
            Get.off(Home());
          },
        ),
      ),
    );
  }
}
