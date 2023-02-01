import 'package:get/get.dart';

/// <---1 create class of the object that you want to observe
// ignore: camel_case_types
class coinsController extends GetxController {
  var initCoinsState = true;
  var coins = 0.obs;
  incrementCoins(final _coins) => coins += _coins;
  initCoinsChanger(final b) => initCoinsState = b;
  initiCoins() => coins = 0.obs;
}
