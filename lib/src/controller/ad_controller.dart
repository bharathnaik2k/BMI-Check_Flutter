import 'dart:developer';

import 'package:bmi_pro/src/ad_helper/ads_helper.dart';
import 'package:flutter/material.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';

class AdController with ChangeNotifier {
  // BannerAd
  BannerAd? bannerAd;
  bool isBannerLoaded = false;
  // BannerAd2
  BannerAd? bannerAd2;
  bool isBannerLoaded2 = false;
  // NativeAd
  NativeAd? nativeAd;
  bool isNativeLoaded = false;

  // BannerAd
  void get loadBannerAd {
    BannerAd(
      size: AdSize.banner,
      adUnitId: AdsHelper.bannerAdId,
      listener: BannerAdListener(
        onAdLoaded: (ad) {
          debugPrint('Called BannerAd');
          log('Called BannerAd');
          bannerAd = ad as BannerAd;
          isBannerLoaded = true;
          debugPrint('Succesfully Loaded BannerAd');
          log('Succesfully Loaded BannerAd');
          notifyListeners();
        },
        onAdFailedToLoad: (ad, error) {
          debugPrint('failed $error BannerAd');
          log('failed $error BannerAd');
          ad.dispose();
        },
      ),
      request: const AdRequest(),
    ).load();
  }

  // // BannerAd2
  void get loadBannerAd2 {
    BannerAd(
      size: AdSize.banner,
      adUnitId: AdsHelper.bannerAdId2,
      listener: BannerAdListener(
        onAdLoaded: (ad) {
          debugPrint('Called');
          log('Called BannerAd2');

          bannerAd2 = ad as BannerAd;
          isBannerLoaded2 = true;
          debugPrint('Succesfully Loaded2');
          log('Succesfully Loaded BannerAd2');

          notifyListeners();
        },
        onAdFailedToLoad: (ad, error) {
          debugPrint('failed 2 $error');
          log('failed $error BannerAd2');

          ad.dispose();
        },
      ),
      request: const AdRequest(),
    ).load();
  }

  // NativeAd
  void get loadNativeAd {
    nativeAd = NativeAd(
      adUnitId: AdsHelper.nativeAdId,
      request: const AdRequest(),
      listener: NativeAdListener(
        onAdLoaded: (ad) {
          // if (!mounted) return;
          debugPrint('Called NativeAd');
          log('Called NativeAd');
          nativeAd = ad as NativeAd;
          debugPrint('Succesfully Loaded NativeAd');
          log('Succesfully Loaded NativeAd');
          isNativeLoaded = true;
          notifyListeners();
        },
        onAdFailedToLoad: (ad, error) {
          debugPrint('failed $error NativeAd');
          log('failed $error NativeAd');
          ad.dispose();
        },
      ),
      nativeTemplateStyle: NativeTemplateStyle(
        templateType: TemplateType.medium,
        mainBackgroundColor: Colors.white,
        cornerRadius: 12.0,
        callToActionTextStyle: NativeTemplateTextStyle(
          textColor: Colors.white,
          backgroundColor: Colors.blueAccent,
          style: NativeTemplateFontStyle.bold,
          size: 14.0,
        ),
        primaryTextStyle: NativeTemplateTextStyle(
          textColor: Colors.black,
          backgroundColor: Colors.transparent,
          style: NativeTemplateFontStyle.bold,
          size: 16.0,
        ),
        secondaryTextStyle: NativeTemplateTextStyle(
          textColor: Colors.grey,
          backgroundColor: Colors.transparent,
          style: NativeTemplateFontStyle.normal,
          size: 14.0,
        ),
        tertiaryTextStyle: NativeTemplateTextStyle(
          textColor: Colors.grey,
          backgroundColor: Colors.transparent,
          style: NativeTemplateFontStyle.normal,
          size: 12.0,
        ),
      ),
    )..load();
    // notifyListeners();
    // nativeAd?.load();
  }

  @override
  void dispose() {
    bannerAd?.dispose();
    nativeAd?.dispose();
    super.dispose();
  }
}
