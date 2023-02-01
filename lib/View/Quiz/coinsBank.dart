import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:get/get.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';
import '../../main/CurvePainter.dart';
import '../ad_helper/ad_reward_video_manager.dart';
import '../ad_helper/coinsController.dart';

// ignore: camel_case_types
class coinsBank extends StatelessWidget {
  // ignore: non_constant_identifier_names
  final adRewerd_video_Manager = ad_reward_video_manager();
  final coinsController _coinsController = Get.put(coinsController());
  @override
  Widget build(BuildContext context) {
    adRewerd_video_Manager.addAds(false, false, true);
    return Scaffold(
        appBar: AppBar(
            centerTitle: true,
            title: const Text('بنك العملات',
                style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 20.0,
                    color: Colors.white,
                    fontFamily: 'Kufi'))),
        body: Column(
          children: [
            const SizedBox(
              height: 35,
            ),
            Center(
              child: Container(
                height: MediaQuery.of(context).size.height / 4.5, //180
                width: MediaQuery.of(context).size.width / 2, //180
                decoration: const BoxDecoration(
                    image: DecorationImage(
                  alignment: Alignment.center,
                  image: AssetImage(
                    'assets/images/bank05.jpg',
                  ),
                  //fit: BoxFit.none,
                )),
              ),
            ),
            Obx(() => _coinsController.coins.value == 0
                ? const CupertinoActivityIndicator()
                : RichText(
                    text: TextSpan(
                      children: [
                        const WidgetSpan(
                          child: FaIcon(FontAwesomeIcons.coins,
                              color: Color.fromARGB(255, 156, 135, 15)),
                        ),
                        TextSpan(
                            text:
                                ' عدد عملاتك : ${_coinsController.coins.value}',
                            //text: snapshot.data.toString(),
                            style: TextStyle(
                                fontSize:
                                    MediaQuery.of(context).size.height * 0.017,
                                color: Colors.white,
                                fontFamily: 'Kufi'))
                      ],
                    ),
                  )),
            const SizedBox(
              height: 30,
            ),
            SizedBox(
              width: MediaQuery.of(context).size.width / 1.25,
              height: 5, //Use of SizedBox
              child: CustomPaint(
                size: const Size(200, 3),
                painter: CurvePainter(),
              ),
            ),
            const SizedBox(
              height: 10,
            ),
            Column(
              children: [
                Center(
                  child: Padding(
                    padding: const EdgeInsets.only(left: 10.0, right: 10.0),
                    child: Center(
                      child:Text(
                      " أحصل على 4 عملات مقابل كل إعلان تشاهده ",
                      style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize:
                              MediaQuery.of(context).size.height / 55, //15
                          color: Colors.green,
                          fontFamily: 'Kufi'),
                    )),
                  ),
                ),
                const SizedBox(
                  height: 15,
                ),
                Center(
                  child: Padding(
                    padding: const EdgeInsets.only(left: 10.0, right: 10.0),
                    child: Text(
                      textAlign: TextAlign.center,
                      " قم بمشاهدة أكبر عدد من الإعلانات لتحصل على أكبر قدر من العملات لإجتياز كل الإختبارات و ترفع حصيلتك المعرفية ",
                      style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize:
                              MediaQuery.of(context).size.height / 70, //10
                          color: Colors.white,
                          fontFamily: 'Kufi'),
                    ),
                  ),
                ),
                const SizedBox(
                  height: 55,
                ),
                Center(
                  child: ElevatedButton.icon(
                    style: ElevatedButton.styleFrom(
                      side: const BorderSide(color: Colors.orange, width: 2),
                      backgroundColor: Colors.orange,
                    ),
                    onPressed: () {
                      adRewerd_video_Manager.showRewardedAd(context);
                    },
                    label: RichText(
                      text: const TextSpan(
                        children: [
                          TextSpan(
                              text: ' شاهد الآن ',
                              style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 10.0,
                                  color: Colors.white,
                                  fontFamily: 'Kufi')),
                          //TextSpan(text: ' '),
                        ],
                      ),
                    ),
                    icon: const FaIcon(FontAwesomeIcons.youtube),
                    //autofocus: false,
                  ),
                )
              ],
            ),
          ],
        ));
  }
}
