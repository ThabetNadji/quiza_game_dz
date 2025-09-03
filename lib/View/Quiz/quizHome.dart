import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:quiz_game_dz/View/Buttons/quizButton.dart';
import 'package:quiz_game_dz/View/Quiz/coinsBank.dart';
import 'package:quiz_game_dz/View/ad_helper/coinsController.dart';
import '../../Services/quizServices.dart';
import '../../main/CurvePainter.dart';
import '../ad_helper/ad_reward_video_manager.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'userGlobal.dart' as userGlobal;

// ignore: camel_case_types
class quizHome extends StatefulWidget {
  String trimText = "";
  String years = "4eme", level = "2_Secondary";
  @override
  _quizHomeState createState() => _quizHomeState();
}

// ignore: camel_case_types
class _quizHomeState extends State<quizHome> {
  // ignore: unused_field
  final quizServices _quizService = quizServices();
  String trim = "trims";
  final coinsController _coinsController = Get.put(
      coinsController()); //<--- 2 create object from the class of the object that you want to observe
  @override
  void initState() {
    // coins number initialisation
    if (_coinsController.initCoinsState) {
      _quizService
          .getUserCoins(userGlobal.getUserInfo().getUserID())
          .then((value) => setState(() {
                _coinsController.incrementCoins(
                    value); //<--- 3 use this object by incrementCoins method(ex: increment its value )
                _coinsController.initCoinsChanger(false);
              }));
    }
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    String hintText = "إختر الفصل الدراسي";

    // ignore: non_constant_identifier_names
    final adRewerd_video_Manager = ad_reward_video_manager();
    adRewerd_video_Manager.addAds(false, false, true);

    return Column(
      children: <Widget>[
        const SizedBox(height: 30),
        Padding(
          padding: const EdgeInsets.only(left: 20.0, right: 10.0),
          child: IntrinsicHeight(
              child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: <Widget>[
              ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    side: const BorderSide(color: Colors.orange, width: 2),
                    backgroundColor: Colors.orange,
                  ),
                  onPressed: () {
                    //adRewerd_video_Manager.showRewardedAd(context);
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => coinsBank()),
                    );
                  },
                  child: RichText(
                    text: const TextSpan(
                      children: [
                        // WidgetSpan(
                        //child: FaIcon(FontAwesomeIcons.sackDollar),
                        //),
                        TextSpan(
                            text: ' بنك العملات ',
                            style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 10.0,
                                color: Colors.white,
                                fontFamily: 'Kufi')),
                        TextSpan(text: ' '),
                      ],
                    ),
                  )),
              const VerticalDivider(
                color: Colors.white,
                thickness: 0.5,
              ),
              // <----- 4 observe the state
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
                                  fontSize: MediaQuery.of(context).size.height *
                                      0.017,
                                  color: Colors.white,
                                  fontFamily: 'Kufi'))
                        ],
                      ),
                    )),
            ],
          )),
        ),
        const SizedBox(
          //Use of SizedBox
          height: 10,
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
          //Use of SizedBox
          height: 10,
        ),
        Flexible(
          child: Center(
            // ignore: unnecessary_new
            child: new DropdownButton<String>(
              hint: Text(
                hintText,
                style: TextStyle(
                    color: Colors.orange,
                    fontSize: MediaQuery.of(context).size.height * 0.020,
                    fontFamily: 'Kufi'),
              ),
              onChanged: (String? newVal) {
                setState(() {
                  widget.trimText = newVal!;
                  trim = newVal;
                });
              },
              items: <String>[
                'الثلاثي الأول',
                'الثلاثي الثاني',
                'الثلاثي الثالث',
              ].map((String value) {
                return DropdownMenuItem<String>(
                  value: value,
                  child: Column(
                    children: [
                      Center(
                        child: Text(value),
                      ),
                    ],
                  ),
                );
              }).toList(),
            ),
          ),
        ),
        const SizedBox(
          height: 2, //Use of SizedBox
        ),
        widget.trimText != ''
            ? Text(
                '${widget.trimText}   ',
                style: const TextStyle(
                    fontSize: 17.0, color: Colors.green, fontFamily: 'Kufi'),
              )
            : Text(
                widget.trimText,
                style: const TextStyle(
                    fontSize: 20.0, color: Colors.white, fontFamily: 'Kufi'),
              ),
        /* SizedBox(
          width: MediaQuery.of(context).size.width / 2,
          height: 5, //Use of SizedBox
          child: const Divider(color: Colors.white),
        ),*/
        const SizedBox(
          height: 20, //Use of SizedBox
        ),
        const Text(
          'قائمة المواد  ',
          // ignore: prefer_const_constructors
          style: TextStyle(
              fontSize: 20.0, color: Colors.white, fontFamily: 'Kufi'),
        ),
        const SizedBox(
          height: 5, //Use of SizedBox
        ),
        Flexible(
          child: Row(
            mainAxisAlignment:
                MainAxisAlignment.center, //Center Row contents horizontally,
            crossAxisAlignment:
                CrossAxisAlignment.center, //Center Row contents vertically,
            children: [
              quizButton('اللغة العربية', Icons.auto_stories, trim),
              quizButton('الرياضيات', Icons.calculate, trim),
            ],
          ),
        ),
        Flexible(
          child: Row(
            mainAxisAlignment: MainAxisAlignment //
                .center, //Center Row contents horizontally,
            crossAxisAlignment:
                CrossAxisAlignment.center, //Center Row contents vertically,
            children: [
              quizButton('علوم الطبيعة', Icons.biotech_sharp, trim),
              quizButton(' الإسلامية', Icons.brightness_low_outlined, trim),
            ],
          ),
        ),
        Flexible(
          child: Row(
            mainAxisAlignment:
                MainAxisAlignment.center, //Center Row contents horizontally,
            crossAxisAlignment:
                CrossAxisAlignment.center, //Center Row contents vertically,
            children: [
              quizButton('التربية مدنية', Icons.account_balance_outlined, trim),
              quizButton(' الفرنسية', Icons.language, trim),
            ],
          ),
        ),
        Flexible(
          child: Row(
            mainAxisAlignment:
                MainAxisAlignment.center, //Center Row contents horizontally,
            crossAxisAlignment:
                CrossAxisAlignment.center, //Center Row contents vertically,
            children: [
              quizButton('الإجتماعيات', Icons.explore, trim),
              quizButton('الإعلام آلي', Icons.computer, trim),
            ],
          ),
        ),
        Flexible(
          child: Row(
            mainAxisAlignment:
                MainAxisAlignment.center, //Center Row contents horizontally,
            crossAxisAlignment:
                CrossAxisAlignment.center, //Center Row contents vertically,
            children: [
              quizButton('الإنجليزية', Icons.g_translate_sharp, trim),
              quizButton('الفيزياء', Icons.science_outlined, trim),
            ],
          ),
        ),
        const Spacer(),
        const Spacer(),
      ],
    );
  }
}
