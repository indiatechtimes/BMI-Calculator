//import 'dart:math';

import 'package:flutter/material.dart';
import 'package:get/get_rx/get_rx.dart';
import 'package:get/get_state_manager/get_state_manager.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';
//import 'package:bmi/Home.dart';

class Controller extends GetxController {
  // ignore: non_constant_identifier_names
  TextEditingController HeightController = TextEditingController();
  // ignore: non_constant_identifier_names
  TextEditingController WeightController = TextEditingController();

  var bmi = 0.0.obs;

  calculate() {
    double heightincm = double.tryParse(HeightController.text) ?? 0;
    double weight = double.tryParse(WeightController.text) ?? 0;
    double height = heightincm / 100;

    if (height > 0 && weight > 0) {
      bmi.value = weight / (height * height);
    } else {
      bmi.value = 0;
    }
  }

  var currentIndex = 0.obs;
}
