import 'package:google_mobile_ads/google_mobile_ads.dart';

// ignore: camel_case_types
class interstitlaAds {
  InterstitialAd? interstitialAd;
  bool isLoaded = false;
  String idAds = 'ca-app-pub-3513162147938588/7725620811';
  String idAdsTest = 'ca-app-pub-3940256099942544/1033173712';

  // constracter
  interstitlaAds() {
    initAd();
  }

  void initAd() {
    InterstitialAd.load(
        adUnitId: idAdsTest,
        request: const AdRequest(),
        adLoadCallback: InterstitialAdLoadCallback(
            onAdLoaded: onAdLoaded, onAdFailedToLoad: onAdFailedToLoad));
  }

  void onAdFailedToLoad(LoadAdError adError) {
    onAdFailedToLoad:
    (LoadAdError adError) => interstitialAd = null; //<------ must be null
  }

  void onAdLoaded(InterstitialAd ad) {
    interstitialAd = ad;
    isLoaded = true;
    interstitialAd?.fullScreenContentCallback =
        FullScreenContentCallback(onAdDismissedFullScreenContent: (ad) {
      interstitialAd?.dispose();
    }, onAdFailedToShowFullScreenContent: (ad, error) {
      interstitialAd?.dispose();
    });
  }
}
