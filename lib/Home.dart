import 'package:bmi/Controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:bmi/widgets/TextField.dart';
//import 'package:get/get_state_manager/get_state_manager.dart';
//import 'package:bmi/controller.dart';
import 'package:curved_labeled_navigation_bar/curved_navigation_bar.dart';
import 'package:curved_labeled_navigation_bar/curved_navigation_bar_item.dart';
import 'package:bmi/Screens/Emergency.dart';
import 'package:bmi/Screens/Health.dart';
import 'package:bmi/Screens/Profile.dart';

// ignore: must_be_immutable
class Home extends StatelessWidget {
  //TextEditingController HeightController = TextEditingController();
  // TextEditingController WeightController = TextEditingController();

  Home({super.key});

  final Controller controller = Get.put(Controller());

  Widget _getBody(int index) {
    switch (index) {
      case 0:
        return _home();
      case 1:
        return const Health();
      case 2:
        return const Emergency();
      case 3:
        return const Profile();
      default:
        return _home();
    }
  }

  Widget _home() {
    return Padding(
      padding: const EdgeInsets.all(50),
      child: Center(
        child: Column(
          children: [
            Row(
              children: [
                Expanded(
                  child: CustomTextField(
                    controller: controller.HeightController,
                    labelText: "Height in cm",
                  ),
                ),
                const SizedBox(
                  //width: 18,
                  child: Icon(Icons.health_and_safety),
                ),
                Expanded(
                  child: CustomTextField(
                    controller: controller.WeightController,
                    labelText: "Weight in kg",
                  ),
                ),
              ],
            ),
            const SizedBox(
              height: 100,
            ),
            Obx(() => Text(
                  controller.bmi.value == 0
                      ? "Enter valid Value"
                      : "Your BMI is : ${controller.bmi.value.toStringAsFixed(2)}",
                  style: const TextStyle(fontWeight: FontWeight.bold),
                )),
            const SizedBox(
              height: 50,
              child: Icon(Icons.health_and_safety),
            ),
            ElevatedButton(
                onPressed: () {
                  controller.calculate();
                },
                child: const Text(
                  "Calculate",
                  style: TextStyle(fontWeight: FontWeight.bold),
                )),
            const SizedBox(height: 50),
            Obx(() {
              if (controller.bmi.value < 15 && controller.bmi.value > 0) {
                return const Text("Very Severely Underweight",
                    style:
                        TextStyle(fontSize: 20, backgroundColor: Colors.red));
              } else if (controller.bmi.value >= 15 &&
                  controller.bmi.value <= 16) {
                return const Text("Severely UnderWeight",
                    style:
                        TextStyle(fontSize: 20, backgroundColor: Colors.red));
              } else if (controller.bmi.value < 16 &&
                  controller.bmi.value > 18.5) {
                return const Text("UnderWeight",
                    style: TextStyle(
                        fontSize: 20, backgroundColor: Colors.redAccent));
              } else if (controller.bmi.value < 18.5 &&
                  controller.bmi.value < 25) {
                return const Text(
                  "Normal(HEALTHY WEIGHT)",
                  style: TextStyle(fontSize: 20, backgroundColor: Colors.cyan),
                );
              } else if (controller.bmi.value > 25 &&
                  controller.bmi.value < 30) {
                return const Text("Overweight",
                    style: TextStyle(
                        fontSize: 20, backgroundColor: Colors.redAccent));
              } else if (controller.bmi.value > 30 &&
                  controller.bmi.value < 35) {
                return const Text("Moderately Obese",
                    style: TextStyle(
                        fontSize: 20, backgroundColor: Colors.redAccent));
              } else if (controller.bmi.value > 35 &&
                  controller.bmi.value < 40) {
                return const Text("Severely Obese",
                    style:
                        TextStyle(fontSize: 20, backgroundColor: Colors.red));
              } else {
                return const Text("Very Severely Obese",
                    style:
                        TextStyle(fontSize: 20, backgroundColor: Colors.red));
              }
            })
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.cyan,
        title: const Center(child: Text("BMI Calculator")),
      ),
      body: Obx(() => _getBody(controller.currentIndex.value)),
      bottomNavigationBar: CurvedNavigationBar(
        animationDuration: const Duration(milliseconds: 300),
        index: controller.currentIndex.value,
        height: 65,
        items: const [
          CurvedNavigationBarItem(
            child: Icon(Icons.home),
            label: "Home",
          ),
          CurvedNavigationBarItem(
            child: Icon(Icons.health_and_safety),
            label: "Health",
          ),
          CurvedNavigationBarItem(
              child: Icon(Icons.emergency), label: "Emergency"),
          CurvedNavigationBarItem(child: Icon(Icons.person), label: "Profile"),
        ],
        onTap: (index) {
          controller.currentIndex.value = index;
        },
      ),
    );
  }
}
