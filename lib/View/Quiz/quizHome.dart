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
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:quiz_game_dz/View/Buttons/quizButton.dart';
import 'package:quiz_game_dz/View/Quiz/coinsBank.dart';
import 'package:quiz_game_dz/View/ad_helper/coinsController.dart';
import 'package:quiz_game_dz/design_system/ios_theme.dart';
import 'package:quiz_game_dz/design_system/premium_card.dart';
import '../../Services/quizServices.dart';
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
  final quizServices _quizService = quizServices();
  String trim = "trims";
  final coinsController _coinsController = Get.put(coinsController()); 

  @override
  void initState() {
    if (_coinsController.initCoinsState) {
      _quizService
          .getUserCoins(userGlobal.getUserInfo().getUserID())
          .then((value) {
            int coinsVal = 0;
            if (value is int) {
              coinsVal = value;
            } else if (value is Map && value.containsKey('coins')) {
              coinsVal = int.parse(value['coins'].toString());
            } else if (value is String) {
              coinsVal = int.tryParse(value) ?? 0;
            }

            setState(() {
              _coinsController.coins.value = coinsVal;
              _coinsController.initCoinsChanger(false);
            });
          });
    }
    super.initState();
  }

  void _showTrimesterPicker() {
    showCupertinoModalPopup(
      context: context,
      builder: (BuildContext context) => CupertinoActionSheet(
       
        actions: <CupertinoActionSheetAction>[
          CupertinoActionSheetAction(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                if (trim == 'الثلاثي الأول') 
                  const Icon(CupertinoIcons.checkmark, color: CupertinoColors.white, size: 18),
                if (trim == 'الثلاثي الأول') const SizedBox(width: 8),
                const Text('الثلاثي الأول', style: TextStyle(fontFamily: 'Kufi', color: CupertinoColors.white)),
              ],
            ),
            onPressed: () {
              setState(() {
                widget.trimText = 'الثلاثي الأول';
                trim = 'الثلاثي الأول';
              });
              Navigator.pop(context);
            },
          ),
          CupertinoActionSheetAction(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                if (trim == 'الثلاثي الثاني') 
                  const Icon(CupertinoIcons.checkmark, color: CupertinoColors.white, size: 18),
                if (trim == 'الثلاثي الثاني') const SizedBox(width: 8),
                const Text('الثلاثي الثاني', style: TextStyle(fontFamily: 'Kufi', color: CupertinoColors.white)),
              ],
            ),
            onPressed: () {
              setState(() {
                widget.trimText = 'الثلاثي الثاني';
                trim = 'الثلاثي الثاني';
              });
              Navigator.pop(context);
            },
          ),
          CupertinoActionSheetAction(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                if (trim == 'الثلاثي الثالث') 
                  const Icon(CupertinoIcons.checkmark, color: CupertinoColors.white, size: 18),
                if (trim == 'الثلاثي الثالث') const SizedBox(width: 8),
                const Text('الثلاثي الثالث', style: TextStyle(fontFamily: 'Kufi', color: CupertinoColors.white)),
              ],
            ),
            onPressed: () {
              setState(() {
                widget.trimText = 'الثلاثي الثالث';
                trim = 'الثلاثي الثالث';
              });
              Navigator.pop(context);
            },
          ),
        ],
        cancelButton: CupertinoActionSheetAction(
          child: const Text('إلغاء', style: TextStyle(fontFamily: 'Kufi', color: CupertinoColors.white)),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    // initialize ads
    final adRewerd_video_Manager = ad_reward_video_manager();
    adRewerd_video_Manager.addAds(false, false, true);

    final brightness = CupertinoTheme.brightnessOf(context);
    final isDark = brightness == Brightness.dark;

    return CupertinoPageScaffold(
      backgroundColor: isDark ? IOSTheme.scaffoldBackgroundDark : IOSTheme.scaffoldBackgroundLight,
      child: CustomScrollView(
        physics: const AlwaysScrollableScrollPhysics(parent: BouncingScrollPhysics()),
        slivers: [
          
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(IOSTheme.spacing4),
              child: Column(
                children: [
                   // 1. COINS & BANK SECTION
                   // Uses a PremiumCard to group these related items
                   PremiumCard(
                     backgroundColor: isDark ? IOSTheme.darkSurface : IOSTheme.lightSurface,
                     padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                     child: IntrinsicHeight(
                       child: Row(
                         mainAxisAlignment: MainAxisAlignment.spaceAround,
                         children: [
                           // Bank Button
                           CupertinoButton(
                             padding: EdgeInsets.zero,
                             onPressed: () {
                               Navigator.push(
                                 context,
                                 CupertinoPageRoute(builder: (context) => coinsBank()),
                               );
                             },
                             child: Row(
                               children: const [
                                 FaIcon(FontAwesomeIcons.sackDollar, color: CupertinoColors.systemOrange, size: 20),
                                 SizedBox(width: 8),
                                 Text(
                                   'بنك العملات',
                                   style: TextStyle(
                                     fontFamily: 'Kufi',
                                     color: CupertinoColors.systemOrange,
                                     fontWeight: FontWeight.bold,
                                     fontSize: 14,
                                   ),
                                 ),
                               ],
                             ),
                           ),
                           
                           VerticalDivider(
                             color: CupertinoColors.systemGrey4.resolveFrom(context),
                             thickness: 1,
                             indent: 8,
                             endIndent: 8,
                           ),

                           // Coins Count
                           Obx(() => Row(
                               children: [
                                 FaIcon(FontAwesomeIcons.coins, 
                                   color: const Color(0xFFFFD700), // Gold
                                   size: 20,
                                 ),
                                 const SizedBox(width: 8),
                                 Text(
                                   '${_coinsController.coins.value}',
                                   style: IOSTheme.headline.copyWith(
                                     fontFamily: 'SF Pro Display', // Numbers look better
                                     color: isDark ? IOSTheme.darkTextPrimary : IOSTheme.lightTextPrimary,
                                   ),
                                 ),
                               ],
                             ),
                           ),
                         ],
                       ),
                     ),
                   ),

                   const SizedBox(height: IOSTheme.spacing6),

                   // 2. TRIMESTER SELECTION
                   // Cleaner action sheet trigger
                   PremiumCard(
                     onPressed: _showTrimesterPicker,
                     child: Row(
                       mainAxisAlignment: MainAxisAlignment.center,
                       children: [
                         Text(
                           widget.trimText.isEmpty ? 'إختر الفصل الدراسي' : widget.trimText,
                           style: IOSTheme.body.copyWith(
                             color: widget.trimText.isEmpty 
                               ? (isDark ? IOSTheme.darkTextSecondary : IOSTheme.lightTextSecondary)
                               : CupertinoColors.white,
                             fontFamily: 'Kufi',
                             fontWeight: FontWeight.w600,
                           ),
                         ),
                         const SizedBox(width: IOSTheme.spacing2),
                         const Icon(
                           CupertinoIcons.chevron_up_chevron_down,
                           color: CupertinoColors.systemGrey,
                           size: 16,
                         ),
                       ],
                     ),
                   ),

                   const SizedBox(height: IOSTheme.spacing8),

                   // 3. SUBJECTS TITLE
                  /*  Align(
                     alignment: Alignment.centerRight,
                     child: Text(
                       'المواد الدراسية',
                       style: IOSTheme.title2.copyWith(
                         color: isDark ? IOSTheme.darkTextPrimary : IOSTheme.lightTextPrimary,
                         fontFamily: 'Kufi',
                       ),
                     ),
                   ), */
                   const SizedBox(height: IOSTheme.spacing4),

                   // 4. SUBJECTS GRID
                   Wrap(
                     spacing: IOSTheme.spacing3,
                     runSpacing: IOSTheme.spacing3, 
                     alignment: WrapAlignment.center,
                     children: [
                       QuizButton('اللغة العربية', Icons.auto_stories, trim, color: CupertinoColors.systemOrange),
                       QuizButton('الرياضيات', Icons.calculate, trim, color: CupertinoColors.systemBlue),
                       QuizButton('علوم الطبيعة', Icons.biotech_sharp, trim, color: CupertinoColors.systemGreen),
                       QuizButton(' الإسلامية', Icons.brightness_low_outlined, trim, color: CupertinoColors.systemTeal),
                       QuizButton('التربية مدنية', Icons.account_balance_outlined, trim, color: CupertinoColors.systemIndigo),
                       QuizButton(' الفرنسية', Icons.language, trim, color: CupertinoColors.systemPink),
                       QuizButton('الإجتماعيات', Icons.explore, trim, color: CupertinoColors.systemBrown),
                       QuizButton('الإعلام آلي', Icons.computer, trim, color: CupertinoColors.systemGrey),
                       QuizButton('الإنجليزية', Icons.g_translate_sharp, trim, color: CupertinoColors.systemRed),
                       QuizButton('الفيزياء', Icons.science_outlined, trim, color: CupertinoColors.systemPurple),
                     ],
                   ),
                   
                   const SizedBox(height: 40),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
