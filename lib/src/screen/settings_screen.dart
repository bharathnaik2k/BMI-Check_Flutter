import 'dart:developer';

import 'package:bmi_pro/src/controller/ad_controller.dart';
import 'package:bmi_pro/src/controller/settings_controller.dart';
import 'package:bmi_pro/src/widgets/homescreen_widgets/app_bar.dart';
import 'package:flutter/material.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  static final Uri _url = Uri.parse(
    'https://www.instagram.com/bharathnaik.ai/',
  );

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  Future<void> get _launchUrl async {
    if (!await launchUrl(SettingsScreen._url)) {
      throw Exception('Could not launch ${SettingsScreen._url}');
    }
  }

  @override
  Scaffold build(BuildContext context) {
    log('build');

    final settingController = Provider.of<SettingsController>(
      context,
      listen: false,
    );
    final adController = Provider.of<AdController>(context, listen: false);
    settingController.appVersionCheck;
    // return Scaffold(
    //   appBar: appBar,
    //   body: SafeArea(
    //     child: ListView(
    //       children: <Widget>[
    //         Container(
    //           margin: const EdgeInsets.all(10),
    //           padding: const EdgeInsets.all(10),
    //           decoration: BoxDecoration(
    //             borderRadius: BorderRadius.circular(10),
    //             color: const Color.fromARGB(255, 226, 226, 226),
    //           ),
    //           child: Row(
    //             children: [
    //               const Text(
    //                 'Contact Us',
    //                 style: TextStyle(fontSize: 20),
    //               ),
    //               const Spacer(),
    //               IconButton(
    //                 onPressed: () => _launchUrl,
    //                 icon: const Icon(Icons.arrow_forward),
    //               ),
    //             ],
    //           ),
    //         ),
    //         versionCard,
    //         // const Spacer(),
    //         if (adController.bannerAd != null)
    //           SizedBox(
    //             width: adController.bannerAd!.size.width.toDouble(),
    //             height: adController.bannerAd!.size.height.toDouble(),
    //             child: AdWidget(ad: adController.bannerAd!),
    //           ),
    //       ],
    //     ),
    //   ),
    //   bottomNavigationBar: const SafeArea(
    //     child: SizedBox(
    //       height: 50,
    //       child: Center(
    //         child: Text('Developed by ❤️ Bharath Naik'),
    //       ),
    //     ),
    //   ),
    // );
    return Scaffold(
      appBar: appBar(context),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: ListView(
                children: <Widget>[
                  Container(
                    margin: const EdgeInsets.all(10),
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                      color: const Color.fromARGB(255, 226, 226, 226),
                    ),
                    child: Row(
                      children: [
                        const Text(
                          'Contact Us',
                          style: TextStyle(fontSize: 20),
                        ),
                        const Spacer(),
                        IconButton(
                          onPressed: () => _launchUrl,
                          icon: const Icon(Icons.arrow_forward),
                        ),
                      ],
                    ),
                  ),
                  versionCard,
                  if (adController.bannerAd2 != null)
                    SizedBox(
                      width: adController.bannerAd2!.size.width.toDouble(),
                      height: adController.bannerAd2!.size.height.toDouble(),
                      child: AdWidget(ad: adController.bannerAd2!),
                    ),
                ],
              ),
            ),
            if (adController.bannerAd != null && adController.isBannerLoaded)
              SizedBox(
                width: adController.bannerAd!.size.width.toDouble(),
                height: adController.bannerAd!.size.height.toDouble(),
                child: AdWidget(ad: adController.bannerAd!),
              ),
            const SizedBox(
              height: 50,
              child: Center(child: Text('Developed by ❤️ Bharath Naik')),
            ),
          ],
        ),
      ),
    );
  }

  Container get versionCard {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 18, horizontal: 10),
      margin: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        color: const Color.fromARGB(255, 234, 234, 234),
      ),
      child: Row(
        children: [
          const Text('App Version', style: TextStyle(fontSize: 20)),
          const Spacer(),
          Consumer<SettingsController>(
            builder: (context, settingController, _) {
              return Text(
                'v${settingController.appVersion}',
                style: const TextStyle(fontSize: 20),
              );
            },
          ),
        ],
      ),
    );
  }
}
