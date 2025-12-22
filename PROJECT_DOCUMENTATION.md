# BMI Calculator Project Documentation

## Project Overview
This is a Flutter-based BMI (Body Mass Index) Calculator app built using the GetX state management library. The app features a bottom navigation bar for switching between different screens (Home, Health, Emergency, Profile) in a tab-based UI, similar to modern mobile apps like Flipkart. The main functionality is BMI calculation based on user-input height and weight.

**Key Technologies:**
- Flutter (UI framework)
- GetX (State management and navigation)
- curved_labeled_navigation_bar (For bottom navigation)

**Project Structure:**
- `lib/main.dart`: Entry point of the app
- `lib/Home.dart`: Main screen with BMI calculator and navigation
- `lib/Controller.dart`: Business logic and state management
- `lib/widgets/TextField.dart`: Reusable custom text field widget
- `lib/Screens/`: Additional screens (Health, Emergency, Profile)

---

## File Explanations

### 1. main.dart
**Purpose:** This is the entry point of the Flutter application. It sets up the app's root widget and initializes the GetX navigation system.

**Code Breakdown:**
```dart
import 'package:bmi/Home.dart';
import 'package:flutter/material.dart';
import 'package:get/get_navigation/src/root/get_material_app.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'BMI',
      debugShowCheckedModeBanner: false,
      home: Home(),
    );
  }
}
```

**Key Components:**
- `main()`: Standard Flutter entry point that runs the app.
- `MyApp`: The root widget, extending `StatelessWidget`.
- `GetMaterialApp`: A wrapper around `MaterialApp` provided by GetX. It enables GetX features like reactive state management and navigation.
  - `title`: Sets the app title (used in task manager, etc.).
  - `debugShowCheckedModeBanner: false`: Hides the debug banner in development.
  - `home: Home()`: Specifies the initial screen (Home widget).

**Why GetMaterialApp?** It integrates GetX for dependency injection, routing, and state management across the app.

---

### 2. Home.dart
**Purpose:** This is the main screen of the app, containing the BMI calculator UI and a bottom navigation bar for switching between tabs (Home, Health, Emergency, Profile). It uses a tab-based approach where the navigation bar stays persistent, and only the body content changes.

**Code Breakdown:**
```dart
import 'package:bmi/Controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:bmi/widgets/TextField.dart';
import 'package:curved_labeled_navigation_bar/curved_navigation_bar.dart';
import 'package:curved_labeled_navigation_bar/curved_navigation_bar_item.dart';
import 'package:bmi/Screens/Emergency.dart';
import 'package:bmi/Screens/Health.dart';
import 'package:bmi/Screens/Profile.dart';

class Home extends StatelessWidget {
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
                const SizedBox(width: 18),
                Expanded(
                  child: CustomTextField(
                    controller: controller.WeightController,
                    labelText: "Weight in kg",
                  ),
                ),
              ],
            ),
            const SizedBox(height: 100),
            Obx(() => Text(controller.bmi.value == 0
                ? "Enter valid Value"
                : "Your BMI is : ${controller.bmi.value.toStringAsFixed(2)}")),
            const SizedBox(height: 50),
            ElevatedButton(
              onPressed: () => controller.calculate(),
              child: const Text("Calculate"),
            ),
            const SizedBox(height: 50),
            Obx(() {
              // BMI category logic (detailed below)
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
          CurvedNavigationBarItem(child: Icon(Icons.home), label: "Home"),
          CurvedNavigationBarItem(child: Icon(Icons.health_and_safety), label: "Health"),
          CurvedNavigationBarItem(child: Icon(Icons.emergency), label: "Emergency"),
          CurvedNavigationBarItem(child: Icon(Icons.person), label: "Profile"),
        ],
        onTap: (index) => controller.currentIndex.value = index,
      ),
    );
  }
}
```

**Key Components:**
- **Imports:** Brings in necessary packages (GetX, Material, custom widgets, screens).
- **Controller Instance:** `Get.put(Controller())` injects the Controller for state management.
- **`_getBody(int index)`:** A method that returns the appropriate widget based on the current navigation index. Uses a switch statement for clean tab switching.
- **`_home()`:** Builds the BMI calculator UI as a separate method for reusability.
- **`Scaffold`:** The main layout widget.
  - `appBar`: Fixed top bar with title.
  - `body`: Reactive via `Obx`, changes content based on `controller.currentIndex`.
  - `bottomNavigationBar`: `CurvedNavigationBar` with items for each tab. `index` binds to `controller.currentIndex` for highlighting. `onTap` updates the index.
- **Tab-Based Navigation:** Unlike full navigation (which pushes screens), this keeps the nav bar persistent and switches body content only.

**Widgets Used:**
- `Padding`: Adds space around the content.
- `Center`: Centers the column.
- `Column`: Vertical layout for UI elements.
- `Row`: Horizontal layout for height/weight inputs.
- `Expanded`: Makes text fields take equal space.
- `SizedBox`: Adds spacing.
- `Obx`: Reactive wrapper for BMI display and categories.
- `ElevatedButton`: Triggers calculation.
- `Text`: Displays BMI value and categories.
- `CurvedNavigationBar`: Third-party widget for curved bottom nav.

**BMI Category Logic:** Inside `Obx`, it checks `controller.bmi.value` and returns styled `Text` widgets for categories like "Normal", "Overweight", etc., based on standard BMI ranges.

---

### 3. TextField.dart
**Purpose:** A reusable custom text field widget for numeric input (height/weight).

**Code Breakdown:**
```dart
import 'package:flutter/material.dart';

class CustomTextField extends StatelessWidget {
  final TextEditingController controller;
  final String labelText;

  const CustomTextField({
    super.key,
    required this.controller,
    required this.labelText,
  });

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      keyboardType: const TextInputType.numberWithOptions(),
      decoration: InputDecoration(
        labelText: labelText,
        border: const OutlineInputBorder(),
      ),
    );
  }
}
```

**Key Components:**
- **Constructor Parameters:** Takes `controller` (for input management) and `labelText` (e.g., "Height in cm").
- **`TextField`:** Core input widget.
  - `controller`: Links to `Controller`'s text controllers for data binding.
  - `keyboardType`: Optimizes keyboard for numbers.
  - `decoration`: Adds label and outline border.

**Why Custom?** Promotes reusability—used for both height and weight inputs without duplicating code.

---

### 4. Controller.dart
**Purpose:** Handles business logic, state management, and data for the app using GetX.

**Code Breakdown:**
```dart
import 'package:flutter/material.dart';
import 'package:get/get_rx/get_rx.dart';
import 'package:get/get_state_manager/get_state_manager.dart';

class Controller extends GetxController {
  TextEditingController HeightController = TextEditingController();
  TextEditingController WeightController = TextEditingController();

  var bmi = 0.0.obs;

  calculate() {
    double heightincm = double.tryParse(HeightController.text) ?? 0;
    double weight = double.tryParse(WeightController.text) ?? 0;
    double height = heightincm / 100;  // Convert cm to meters

    if (height > 0 && weight > 0) {
      bmi.value = weight / (height * height);
    } else {
      bmi.value = 0;
    }
  }

  var currentIndex = 0.obs;
}
```

**Key Components:**
- **TextEditingController Instances:** Manage input for height and weight.
- **`bmi` (RxDouble):** Observable variable for BMI value. Changes trigger UI updates via `Obx`.
- **`calculate()`:** Computes BMI using formula `weight / (height^2)`. Converts height from cm to meters. Sets `bmi.value` to 0 if inputs are invalid.
- **`currentIndex` (RxInt):** Observable for navigation index (0-3). Used in `Home.dart` for tab switching.

**Why GetX Controller?** Extends `GetxController` for reactive state. `Get.put()` in `Home.dart` makes it available app-wide.

---

## How the App Works
1. **Startup:** `main.dart` launches `Home` via `GetMaterialApp`.
2. **UI Rendering:** `Home` builds with BMI inputs, display, and nav bar.
3. **User Input:** Height/weight entered via `CustomTextField`.
4. **Calculation:** Button press calls `controller.calculate()`, updating `bmi`.
5. **Reactive Updates:** `Obx` widgets rebuild to show BMI and category.
6. **Navigation:** Tapping nav bar updates `currentIndex`, switching body content via `_getBody`.

## Widgets and Components Summary
- **StatelessWidget:** Used for UI that doesn't need internal state (Home, CustomTextField).
- **Scaffold:** App structure (app bar, body, nav bar).
- **Obx:** Reactive wrapper for GetX observables.
- **TextField/ElevatedButton/Text:** Standard input/display widgets.
- **CurvedNavigationBar:** Custom nav widget for tab switching.
- **Padding/Center/Column/Row:** Layout widgets for positioning.

This documentation covers the project as of now. For PDF, copy this Markdown to a tool like Typora or Pandoc for conversion.