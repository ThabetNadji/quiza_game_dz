import 'package:back_button_interceptor/back_button_interceptor.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:quiz_game_dz/Services/courseNameConvertisor.dart';
import 'package:quiz_game_dz/Services/quizServices.dart';
import 'package:quiz_game_dz/View/Quiz/resultWidget.dart';
import 'package:percent_indicator/circular_percent_indicator.dart';
import 'package:quiz_game_dz/design_system/ios_theme.dart';
import 'package:quiz_game_dz/design_system/premium_card.dart';
import '../ad_helper/coinsController.dart';
import 'getNote.dart';
import 'userGlobal.dart' as userGlobal;

class ShowResultWidget extends StatefulWidget {
  final List<resultWidget> resultWidgets;
  final int scoreExam;

  const ShowResultWidget({
    Key? key,
    required this.resultWidgets,
    required this.scoreExam,
  }) : super(key: key);

  @override
  State<ShowResultWidget> createState() => _ShowResultWidgetState();
}

class _ShowResultWidgetState extends State<ShowResultWidget> {
  final coinsController _coinsController = Get.put(coinsController());
  final quizServices _quizService = quizServices();
  final courseNameConvertisor _converter = courseNameConvertisor();
  bool _hasProcessed = false;

  @override
  void initState() {
    super.initState();
    _processResults();
    BackButtonInterceptor.add(myInterceptor);
  }

  void _processResults() async {
    if (_hasProcessed) return;
    _hasProcessed = true;

    try {
      final String uID = userGlobal.getUserInfo().getUserID();
      if (uID == '/' || uID.isEmpty) return;

      // 1. Update Global Score in memory
      int currentUserScore = userGlobal.getUserInfo().getScore();
      if (currentUserScore < 0) currentUserScore = 0;
      int newTotalScore = widget.scoreExam + currentUserScore;
      userGlobal.getUserInfo().setScore(newTotalScore);
      
      // 2. Sync everything to server
      // We await these to ensure they complete before the user leaves the screen
      await Future.wait<dynamic>([
        _quizService.updateScore(uID, newTotalScore),
        _saveExamRecord(uID),
      ]);
      
      print("Results synchronization complete for user: $uID");
    } catch (e) {
      print("Error in _processResults: $e");
    }
  }

  Future<void> _saveExamRecord(String uID) async {
    String? seasonValue = await _quizService.getSeason();
    if (seasonValue != null) {
      String s = seasonValue.toString();
      String formattedSeason = "${s.substring(0, 4)}-${s.substring(4, 8)}";
      String courseName = _converter.convCourseName(userGlobal.getExamName());
      String trim = _converter.convTrim(userGlobal.getTrimester());
      String examNum = userGlobal.getExamNum();
      String examSchema = '$formattedSeason.$courseName.$trim.$examNum';
      
      await _quizService.saveExam(uID, examSchema, widget.scoreExam);
    }
  }

  bool myInterceptor(bool stopDefaultButtonEvent, RouteInfo info) {
    Navigator.pop(context);
    return true;
  }

  @override
  void dispose() {
    BackButtonInterceptor.remove(myInterceptor);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final getNote noteFinder = getNote();
    final String noteText = noteFinder.getNoteResult(widget.scoreExam);
    final isDark = CupertinoTheme.brightnessOf(context) == Brightness.dark;

    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          color: Color(0xFF010842),
          gradient: RadialGradient(
            center: Alignment.center,
            radius: 1.5,
            colors: [
              Color(0xFF032154),
              Color(0xFF010842),
              Color(0xFF000428),
            ],
          ),
        ),
        child: CustomScrollView(
          physics: const BouncingScrollPhysics(),
          slivers: [
            _buildAppBar(context),
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  children: [
                    _buildScoreGauge(context),
                    const SizedBox(height: 16),
                    _buildNoteBadge(noteText),
                    const SizedBox(height: 32),
                    _buildResultHeader(),
                  ],
                ),
              ),
            ),
            _buildResultList(),
            const SliverToBoxAdapter(child: SizedBox(height: 40)),
          ],
        ),
      ),
    );
  }

  Widget _buildAppBar(BuildContext context) {
    return SliverAppBar(
      backgroundColor: Colors.transparent,
      elevation: 0,
      centerTitle: true,
      pinned: true,
      title: const Text(
        'النتيـجـة النهائيـة',
        style: TextStyle(
          fontFamily: 'Kufi',
          fontWeight: FontWeight.bold,
          color: Colors.white,
        ),
      ),
      leading: IconButton(
        icon: const Icon(CupertinoIcons.chevron_back, color: Colors.white),
        onPressed: () {
          Navigator.pop(context);
        },
      ),
    );
  }

  Widget _buildScoreGauge(BuildContext context) {
    Color progressColor = Colors.orange;
    if (widget.scoreExam >= 15) progressColor = const Color(0xFFFFD700); // Gold
    else if (widget.scoreExam >= 10) progressColor = CupertinoColors.systemGreen;

    return CircularPercentIndicator(
      radius: 90.0,
      lineWidth: 12.0,
      animation: true,
      animationDuration: 2000,
      percent: (widget.scoreExam.clamp(0, 20)) / 20.0,
      center: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            '${widget.scoreExam}',
            style: const TextStyle(
              fontSize: 48,
              fontWeight: FontWeight.bold,
              color: Colors.white,
              fontFamily: 'SF Pro Display',
            ),
          ),
          const Text(
            '/ 20',
            style: TextStyle(
              fontSize: 18,
              color: Colors.white70,
              fontFamily: 'SF Pro Display',
            ),
          ),
        ],
      ),
      circularStrokeCap: CircularStrokeCap.round,
      backgroundColor: Colors.white12,
      progressColor: progressColor,
    );
  }

  Widget _buildNoteBadge(String note) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.1),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.white24),
      ),
      child: Text(
        note,
        style: const TextStyle(
          color: Colors.white,
          fontFamily: 'Kufi',
          fontWeight: FontWeight.bold,
          fontSize: 16,
        ),
      ),
    );
  }

  Widget _buildResultHeader() {
    return const Padding(
      padding: EdgeInsets.symmetric(horizontal: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          Text(
            'تفاصيل الإجابات',
            style: TextStyle(
              color: Colors.white,
              fontFamily: 'Kufi',
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildResultList() {
    return SliverList(
      delegate: SliverChildBuilderDelegate(
        (context, index) {
          final result = widget.resultWidgets[index];
          final isCorrect = result.repU == result.correctRe;
          
          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: PremiumCard(
              backgroundColor: Colors.white.withOpacity(0.05),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Container(
                        padding: const EdgeInsets.all(4),
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: isCorrect ? Colors.green.withOpacity(0.2) : Colors.red.withOpacity(0.2),
                        ),
                        child: Icon(
                          isCorrect ? CupertinoIcons.checkmark_alt : CupertinoIcons.xmark,
                          color: isCorrect ? Colors.greenAccent : Colors.redAccent,
                          size: 20,
                        ),
                      ),
                      Text(
                        'السؤال ${index + 1}',
                        style: const TextStyle(
                          color: Colors.white54,
                          fontSize: 12,
                          fontFamily: 'SF Pro Display',
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text(
                    result.textQ,
                    textAlign: TextAlign.right,
                    textDirection: TextDirection.rtl,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 15,
                      fontFamily: 'Kufi',
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 12),
                  _buildDetailRow('إجابتك:', result.repU == ' ' ? 'لم تجب' : result.repU, isCorrect ? Colors.greenAccent : Colors.redAccent),
                  const SizedBox(height: 4),
                  _buildDetailRow('الصحيحة:', result.correctRe, Colors.greenAccent),
                ],
              ),
            ),
          );
        },
        childCount: widget.resultWidgets.length,
      ),
    );
  }

  Widget _buildDetailRow(String label, String value, Color valueColor) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        Expanded(
          child: Text(
            value,
            textAlign: TextAlign.right,
            textDirection: TextDirection.rtl,
            style: TextStyle(
              color: valueColor,
              fontSize: 14,
              fontFamily: 'Kufi',
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        const SizedBox(width: 8),
        Text(
          label,
          style: const TextStyle(
            color: Colors.white38,
            fontSize: 13,
            fontFamily: 'Kufi',
          ),
        ),
      ],
    );
  }
}
