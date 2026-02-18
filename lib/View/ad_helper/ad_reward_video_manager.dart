import 'dart:io';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_rx/src/rx_types/rx_types.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';
import 'package:universal_html/js.dart';
import '../Quiz/userGlobal.dart' as userGlobal;
import '../../Services/quizServices.dart';
import 'coinsController.dart';

// ignore: camel_case_types
class ad_reward_video_manager {
  //BannerAd? _bannerAd;
  //InterstitialAd? _interstitialAd;
  RewardedAd? _rewardedAd;
  final quizServices _quizService = quizServices();
  final coinsController _coinsController = Get.put(coinsController());
  String testAdsId = 'ca-app-pub-3940256099942544/5224354917';
  String realAdsId = 'ca-app-pub-3513162147938588/2640612800';
  // ignore: prefer_final_fields, unused_field, non_constant_identifier_names

  void loadRewardedAd() {
    RewardedAd.load(
        adUnitId: realAdsId,
        request: const AdRequest(),
        rewardedAdLoadCallback:
            RewardedAdLoadCallback(onAdLoaded: (RewardedAd ad) {
          _rewardedAd = ad;
        }, onAdFailedToLoad: (LoadAdError error) {
          print('---------------reward_error-------------------------');
          print(error);
          _rewardedAd = null;
        }));
  }

  void addAds(bool interstitial, bool bannerAd, bool rewardedAd) {
    if (rewardedAd) {
      loadRewardedAd();
    }
  }

  void showRewardedAd(BuildContext context) {
    if (_rewardedAd != null) {
      _rewardedAd!.fullScreenContentCallback = FullScreenContentCallback(
          onAdShowedFullScreenContent: (RewardedAd ad) {
        print("Ad onAdShowedFullScreenContent ...");
      }, onAdDismissedFullScreenContent: (RewardedAd ad) {
        ad.dispose();
        loadRewardedAd();
      }, onAdFailedToShowFullScreenContent: (RewardedAd ad, AdError error) {
        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
          content: Text("no ads right now, try again "),
        ));
        ad.dispose();
        loadRewardedAd();
      });
      _rewardedAd!.setImmersiveMode(true);
      _rewardedAd!.show(
          onUserEarnedReward: (AdWithoutView ad, RewardItem reward) {
        print("${reward.amount} ${reward.type}");
        Fluttertoast.showToast(
          msg: " أحسنت، تم إضافة 12 عملات جديدة الى حسابك  ",
          textColor: Colors.white,
          toastLength: Toast.LENGTH_LONG,
          timeInSecForIosWeb: 7,
          gravity: ToastGravity.CENTER,
          backgroundColor: const Color.fromARGB(255, 55, 136, 80),
        );
        // Update local controller first
        int rewardAmount = reward.amount.toInt();
        _coinsController.incrementCoins(rewardAmount);
        
        // Sync the DELTA to the server (backend is additive)
        _quizService.setUserCoins(
            userGlobal.getUserInfo().userID.toString(), 
            rewardAmount
        );
      });
    } else {
      Fluttertoast.showToast(
        msg: "  عذرا لم يتم العثور على إعلان مناسب لك، أعد المحاولة مرة أخرى ",
        textColor: Colors.white,
        toastLength: Toast.LENGTH_LONG,
        timeInSecForIosWeb: 7,
        gravity: ToastGravity.CENTER,
        backgroundColor: const Color.fromARGB(255, 158, 94, 21),
      );
    }
  }

  void disposeAds() {
    _rewardedAd?.dispose();
  }
}
