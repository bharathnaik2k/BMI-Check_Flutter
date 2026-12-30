import 'package:bmi_pro/src/const/homescreen_const.dart';
import 'package:flutter/material.dart';

class BmiController extends ChangeNotifier {
  double? bmiData;
  String? bmiNote;
  String? bmiImage;
  Color? bmiColor;
  bool isCm = true;

  final TextEditingController weightcontroller = TextEditingController();
  final TextEditingController heightcontroller = TextEditingController();

  // void get calculate {
  //   double height =
  //       (double.parse(heightcontroller.text.trim()).toInt() / 100) * 2;
  //   bmiData = double.parse(weightcontroller.text.trim()).toInt() / height;
  //   resultData();
  //   notifyListeners();
  // }
  void toggleUnit() {
    isCm = !isCm;
    notifyListeners();
  }

  void get calculate {
    String h = heightcontroller.text.trim();
    if (h.isEmpty) return;
    double heightInMeters;
    if (isCm) {
      heightInMeters = double.parse(h) / 100;
    } else {
      if (h.endsWith('.')) {
        h = '${h}0';
      }
      List<String> parts = h.split('.');
      double feet = double.parse(parts[0]);
      double inches = parts.length > 1 ? double.parse(parts[1]) : 0;
      double heightInCm = (feet * 30.48) + (inches * 2.54);
      heightInMeters = heightInCm / 100;
    }
    bmiData =
        double.parse(weightcontroller.text.trim()).toInt() /
        (heightInMeters * heightInMeters);

    resultData();
    notifyListeners();
  }

  void resultData() {
    if (bmiData! >= 1 && bmiData! < 18.5) {
      bmiNote = 'Under Weight';
      bmiImage = HomeScreenAssets.underWeightBMIRange;
      bmiColor = const Color.fromARGB(255, 165, 124, 0);
    } else if (bmiData! >= 18.5 && bmiData! < 24.9) {
      bmiNote = 'Normal Weight';
      bmiImage = HomeScreenAssets.normalBMIRange;
      bmiColor = const Color.fromARGB(255, 0, 148, 22);
    } else if (bmiData! >= 25.0 && bmiData! < 29.9) {
      bmiNote = 'Over Weight';
      bmiImage = HomeScreenAssets.overweightBMIRange;
      bmiColor = const Color.fromARGB(255, 146, 81, 81);
    } else if (bmiData! >= 30.0 && bmiData! < 39.9) {
      bmiNote = 'Obesity';
      bmiImage = HomeScreenAssets.obesityBMIRange;
      bmiColor = const Color.fromARGB(255, 150, 57, 50);
    } else if (bmiData! >= 40.0) {
      bmiNote = 'Severe Obesity';
      bmiImage = HomeScreenAssets.severeBMIRange;
      bmiColor = const Color.fromARGB(255, 133, 9, 0);
    } else {
      bmiData = 0;
      bmiColor = Colors.black;
      bmiNote = 'Enter correct value';
      bmiImage = HomeScreenAssets.erorrIcon;
    }
  }

  @override
  void dispose() {
    heightcontroller.dispose();
    weightcontroller.dispose();
    super.dispose();
  }
}
