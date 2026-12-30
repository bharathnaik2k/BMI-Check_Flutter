import 'dart:developer';

import 'package:bmi_pro/src/const/homescreen_const.dart';
import 'package:bmi_pro/src/controller/ad_controller.dart';
import 'package:bmi_pro/src/controller/bmi_controller.dart';
import 'package:bmi_pro/src/widgets/homescreen_widgets/app_bar.dart';
import 'package:bmi_pro/src/widgets/homescreen_widgets/bmislogan.dart';
import 'package:bmi_pro/src/widgets/homescreen_widgets/healthy_bmi_range.dart';
import 'package:bmi_pro/src/widgets/homescreen_widgets/inputtiles.dart';
import 'package:bmi_pro/src/widgets/homescreen_widgets/resultarea_container.dart';
import 'package:bmi_pro/src/widgets/homescreen_widgets/snackbar_widget.dart';
import 'package:flutter/material.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';
import 'package:provider/provider.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  void initState() {
    super.initState();
    final adController = Provider.of<AdController>(context, listen: false);
    adController.loadNativeAd;
    adController.loadBannerAd;
    adController.loadBannerAd2;
  }

  @override
  Widget build(BuildContext context) {
    final bmiControllers = Provider.of<BmiController>(context, listen: false);
    log('build');
    return Scaffold(
      appBar: appBar(context),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(10.0),
            child: Column(
              children: <Widget>[
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Image.asset(scale: 11, HomeScreenAssets.logo512),
                    const SizedBox(width: 10),
                    Column(
                      children: [
                        bmiSlogan('Eat Wise,                  '),
                        bmiSlogan('          Exercise and Rise'),
                      ],
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                Container(
                  padding: const EdgeInsets.all(14.0),
                  decoration: BoxDecoration(
                    boxShadow: const <BoxShadow>[
                      BoxShadow(
                        spreadRadius: 0.1,
                        blurRadius: 10,
                        color: Color.fromARGB(255, 0, 0, 0),
                      ),
                    ],
                    borderRadius: BorderRadius.circular(15),
                    color: const Color.fromARGB(255, 246, 255, 114),
                  ),
                  child: Column(
                    children: <Widget>[
                      inputTile(
                        bmiControllers.weightcontroller,
                        HomeScreenAssets.weightSVG,
                        'Weight :',
                        'kg(eg. 60)',
                      ),
                      const SizedBox(height: 12),
                      Consumer<BmiController>(
                        builder: (context, bmiController, _) {
                          return inputTile(
                            bmiController.heightcontroller,
                            HomeScreenAssets.heightSVG,
                            'Height :',
                            bmiController.isCm
                                ? 'cm(eg. 175)'
                                : 'ft&in (eg 5.11)',
                            suffixIcon: SizedBox(
                              width: 50,
                              child: GestureDetector(
                                onTap: () {
                                  bmiController.toggleUnit();
                                },
                                child: Center(
                                  child: Text(
                                    bmiController.isCm ? 'cm' : 'ft&in',
                                    style: const TextStyle(
                                      fontWeight: FontWeight.bold,
                                      color: Colors.red,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          );
                        },
                      ),
                      const SizedBox(height: 12),
                      checkButton(context),
                    ],
                  ),
                ),
                const SizedBox(height: 12),
                healthyBmiRange,
                const SizedBox(height: 12),
                Consumer<AdController>(
                  builder: (context, adController, _) {
                    return Consumer<BmiController>(
                      builder: (context, bmiController, _) {
                        return bmiController.bmiData == null
                            ? (adController.isNativeLoaded &&
                                      adController.nativeAd != null)
                                  ? ConstrainedBox(
                                      constraints: const BoxConstraints(
                                        minWidth: 320,
                                        minHeight: 320,
                                        maxWidth: 400,
                                        maxHeight: 400,
                                      ),
                                      child: Container(
                                        decoration: BoxDecoration(
                                          color: const Color.fromARGB(
                                            255,
                                            255,
                                            255,
                                            255,
                                          ),
                                          borderRadius: BorderRadius.circular(
                                            10,
                                          ),
                                          border: Border.all(
                                            color: const Color.fromARGB(
                                              255,
                                              120,
                                              120,
                                              120,
                                            ),
                                            width: 1,
                                          ),
                                        ),
                                        child: AdWidget(
                                          ad: adController.nativeAd!,
                                        ),
                                      ),
                                    )
                                  : const SizedBox()
                            : outputArea(
                                bmiController.bmiData!,
                                bmiController.bmiColor!,
                                bmiController.bmiNote!,
                                bmiController.bmiImage!,
                              );
                      },
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // Result Check Batton
  Row checkButton(BuildContext context) {
    final bmiController = Provider.of<BmiController>(context, listen: false);
    final adController = Provider.of<AdController>(context, listen: false);
    return Row(
      children: [
        Expanded(
          child: Consumer<BmiController>(
            builder: (context, bmiControllers, _) {
              return TextButton(
                style: const ButtonStyle(
                  minimumSize: WidgetStatePropertyAll(Size(180, 40)),
                  backgroundColor: WidgetStatePropertyAll(
                    Color.fromARGB(255, 139, 139, 139),
                  ),
                ),
                onPressed: () {
                  bmiControllers.bmiData = null;
                  bmiControllers.heightcontroller.text = '';
                  bmiControllers.weightcontroller.text = '';
                  bmiControllers.bmiData = null;
                },
                child: const Text(
                  'Clear All',
                  style: TextStyle(color: Color.fromARGB(255, 255, 255, 255)),
                ),
              );
            },
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: TextButton(
            style: const ButtonStyle(
              minimumSize: WidgetStatePropertyAll(Size(180, 40)),
              backgroundColor: WidgetStatePropertyAll(
                Color.fromARGB(255, 0, 145, 5),
              ),
            ),
            onPressed: () {
              final heightValue = bmiController.heightcontroller.text.trim();
              final weightValue = bmiController.weightcontroller.text.trim();
              if (bmiController.heightcontroller.text.isNotEmpty &&
                  bmiController.weightcontroller.text.isNotEmpty) {
                if (heightValue == '.' ||
                    heightValue.split('.').length > 2 ||
                    heightValue.isEmpty ||
                    weightValue == '.' ||
                    weightValue.split('.').length > 2 ||
                    weightValue.isEmpty) {
                  SnackbarWidget.showSnackBar(
                    context,
                    'Please enter valid value',
                  );
                } else {
                  adController.nativeAd = null;
                  adController.isNativeLoaded = false;
                  // adController.nativeAd?.dispose();
                  adController.bannerAd = null;
                  adController.isBannerLoaded = false;
                  // adController.bannerAd?.dispose();
                  // called
                  adController.loadNativeAd;
                  adController.loadBannerAd;
                  bmiController.calculate;
                  if (context.mounted) {
                    FocusScope.of(context).unfocus();
                  }
                }
              } else {
                SnackbarWidget.showSnackBar(context, 'Please enter value');
              }
            },
            child: const Text(
              'Check',
              style: TextStyle(color: Color.fromARGB(255, 255, 255, 255)),
            ),
          ),
        ),
      ],
    );
  }
}
