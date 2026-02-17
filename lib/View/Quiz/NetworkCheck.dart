import 'package:connectivity_plus/connectivity_plus.dart';
import 'dart:async';
import 'package:data_connection_checker_nulls/data_connection_checker_nulls.dart';

class NetworkCheck {
  Future<String> isInternet() async {
    try {
      var connectivityResult =
          await (Connectivity().checkConnectivity()).timeout(
        const Duration(seconds: 5),
      );
      //bool result = await DataConnectionChecker().hasConnection;
      if (connectivityResult.contains(ConnectivityResult.mobile)) {
        // I am connected to a mobile network, make sure there is actually a net connection.
        if (await DataConnectionChecker().hasConnection.timeout(
              const Duration(seconds: 5),
            )) {
          // Mobile data detected & internet connection confirmed.
          return 'true';
        } else {
          // Mobile data detected but no internet connection found.
          return 'false';
        }
      } else if (connectivityResult.contains(ConnectivityResult.wifi)) {
        // I am connected to a WIFI network, make sure there is actually a net connection.
        if (await DataConnectionChecker().hasConnection.timeout(
              const Duration(seconds: 5),
            )) {
          // Wifi detected & internet connection confirmed.
          return 'true';
        } else {
          // Wifi detected but no internet connection found.
          return 'false';
        }
      } else {
        // Neither mobile data or WIFI detected, not internet connection found.
        return 'false';
      }
    } catch (e) {
      return 'false';
    }
  }
}
