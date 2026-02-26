import 'dart:async';
import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:quiz_game_dz/Model/question.dart';
import 'package:quiz_game_dz/Model/userDetails.dart';
import 'package:quiz_game_dz/Model/userInwser.dart';
import 'package:quiz_game_dz/View/Quiz/MillionaireHexagonPainter.dart';
import 'package:quiz_game_dz/View/Quiz/resultWidget.dart';
import 'package:quiz_game_dz/View/Quiz/showResultWidget.dart';
import 'package:quiz_game_dz/design_system/ios_theme.dart';
import 'package:quiz_game_dz/Services/quizServices.dart';
import 'package:quiz_game_dz/Services/courseNameConvertisor.dart';
import 'package:quiz_game_dz/View/ad_helper/coinsController.dart';
import 'package:get/get.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'userGlobal.dart' as userGlobal;

class QuizWidget extends StatefulWidget {
  final List<question> listQuiz;
  final userDetails userDet;
  final bool firstQuestion;

  const QuizWidget({
    Key? key,
    required this.listQuiz,
    required this.userDet,
    required this.firstQuestion,
  }) : super(key: key);

  @override
  _QuizWidgetState createState() => _QuizWidgetState();
}

class _QuizWidgetState extends State<QuizWidget> with SingleTickerProviderStateMixin {
  int selectedIndex = -1;
  int? revealedCorrectIndex;
  bool isAnswering = false;
  bool showCorrect = false;
  Set<int> hiddenIndices = {};
  late List<String> currentAnswers;
  final quizServices _quizService = quizServices();
  final coinsController _coinsController = Get.find();

  // ─── Timer ───────────────────────────────────────────────────
  static const int _totalSeconds = 60;
  int _timeLeft = _totalSeconds;
  Timer? _questionTimer;

  void _startTimer() {
    _questionTimer?.cancel();
    _timeLeft = _totalSeconds;
    _questionTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (!mounted) {
        timer.cancel();
        return;
      }
      if (_timeLeft <= 1) {
        timer.cancel();
        _onTimeExpired();
      } else {
        setState(() => _timeLeft--);
      }
    });
  }

  void _onTimeExpired() {
    if (isAnswering) return;
    HapticFeedback.vibrate();
    setState(() {
      isAnswering = true;
      showCorrect = true;
      revealedCorrectIndex = widget.listQuiz[0].correctRepNum - 1;
    });

    // Record a missed answer
    final uIn = userInwser(
      widget.listQuiz[0].questionText,
      ' ', // no answer selected
      currentAnswers[revealedCorrectIndex!],
    );
    userGlobal.addNewAnwser(uIn);

    Future.delayed(const Duration(milliseconds: 2000), () {
      if (!mounted) return;
      widget.listQuiz.removeAt(0);
      if (widget.listQuiz.isNotEmpty) {
        Navigator.pushReplacement(
          context,
          CupertinoPageRoute(
            builder: (context) => QuizWidget(
              listQuiz: widget.listQuiz,
              userDet: widget.userDet,
              firstQuestion: false,
            ),
          ),
        );
      } else {
        _showResults();
      }
    });
  }
  // ─────────────────────────────────────────────────────────────

  @override
  void initState() {
    super.initState();
    _prepareAnswers();
    if (widget.firstQuestion) {
      userGlobal.initAudio();
      userGlobal.playAudio();
      widget.userDet.setScore(0);
      userGlobal.setUserInwserList(<userInwser>[]);
    }
    _startTimer();
  }

  void _prepareAnswers() {
    currentAnswers = [
      widget.listQuiz[0].rep1,
      widget.listQuiz[0].rep2,
      widget.listQuiz[0].rep3,
      widget.listQuiz[0].rep4,
    ];
  }

  void _handleAnswer(int index) async {
    if (isAnswering) return;
    _questionTimer?.cancel(); // stop timer on answer

    setState(() {
      selectedIndex = index;
      isAnswering = true;
    });

    // Provide haptic feedback for selection
    HapticFeedback.mediumImpact();

    // The iconic Millionaire delay for suspense
    await Future.delayed(const Duration(milliseconds: 1500));

    setState(() {
      showCorrect = true;
      revealedCorrectIndex = widget.listQuiz[0].correctRepNum - 1;
    });

    if (index == revealedCorrectIndex) {
      HapticFeedback.lightImpact();
      widget.userDet.setScore(widget.userDet.getScore() + 2);
    } else {
      HapticFeedback.vibrate();
    }

    // Save answer
    final uIn = userInwser(
      widget.listQuiz[0].questionText,
      currentAnswers[index],
      currentAnswers[revealedCorrectIndex!],
    );
    userGlobal.addNewAnwser(uIn);

    await Future.delayed(const Duration(milliseconds: 2000));

    if (!mounted) return;

    // Move to next question or show result
    widget.listQuiz.removeAt(0);
    if (widget.listQuiz.isNotEmpty) {
      Navigator.pushReplacement(
        context,
        CupertinoPageRoute(
          builder: (context) => QuizWidget(
            listQuiz: widget.listQuiz,
            userDet: widget.userDet,
            firstQuestion: false,
          ),
        ),
      );
    } else {
      _showResults();
    }
  }

  Future<bool> _deductCoins(int amount) async {
    int currentCoins = _coinsController.coins.value;
    
    // source of truth check
    if (currentCoins < amount) {
      _showCoinWarning();
      return false;
    }

    try {
      final int newBalance = currentCoins - amount;
      // 1. Local update for instant UI response
      _coinsController.coins.value = newBalance;
      
      // 2. Server sync in background - SEND DELTA (the backend is additive)
      final String uID = userGlobal.getUserInfo().getUserID();
      if (uID != '/' && uID.isNotEmpty) {
        _quizService.setUserCoins(uID, -amount);
      }
      return true;
    } catch (e) {
      print("Coin deduction error: $e");
      return false;
    }
  }

  void _use5050() async {
    if (userGlobal.hasUsed5050 || isAnswering) return;

    if (await _deductCoins(10)) {
      final correctIndex = widget.listQuiz[0].correctRepNum - 1;
      final List<int> wrongIndices = [0, 1, 2, 3]..remove(correctIndex);
      wrongIndices.shuffle();
      
      setState(() {
        userGlobal.hasUsed5050 = true;
        hiddenIndices = {wrongIndices[0], wrongIndices[1]};
      });

      HapticFeedback.heavyImpact();
    }
  }

  void _useAudience() async {
    if (userGlobal.hasUsedAudience || isAnswering) return;

    if (await _deductCoins(10)) {
      // Logic: Weighted randomization
      final correctIndex = widget.listQuiz[0].correctRepNum - 1;
      Map<int, int> percentages = {0: 0, 1: 0, 2: 0, 3: 0};
      
      // Base correct weight is 45%, increases slightly with question number, capped at 85%
      int questionProgress = 11 - widget.listQuiz.length;
      int correctWeight = 45 + (questionProgress * 3) + (new DateTime.now().millisecond % 15);
      if (correctWeight > 85) correctWeight = 85;

      int remaining = 100 - correctWeight;
      List<int> visibleWrongIndices = [0, 1, 2, 3]
          ..remove(correctIndex)
          ..removeWhere((i) => hiddenIndices.contains(i));

      if (visibleWrongIndices.isNotEmpty) {
        for (int i = 0; i < visibleWrongIndices.length - 1; i++) {
          int weight = (new DateTime.now().millisecond % (remaining ~/ 1.5 + 1));
          percentages[visibleWrongIndices[i]] = weight;
          remaining -= weight;
        }
        percentages[visibleWrongIndices.last] = remaining;
      }
      percentages[correctIndex] = correctWeight;

      setState(() {
        userGlobal.hasUsedAudience = true;
      });

      HapticFeedback.mediumImpact();
      _showAudienceDialog(percentages);
    }
  }

  void _showAudienceDialog(Map<int, int> results) {
    showCupertinoDialog(
      context: context,
      builder: (context) => CupertinoAlertDialog(
        title: const Text('تصويت الجمهور', style: TextStyle(fontFamily: 'Kufi', fontSize: 20)),
        content: Padding(
          padding: const EdgeInsets.only(top: 25, bottom: 10),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            crossAxisAlignment: CrossAxisAlignment.end,
            children: List.generate(4, (index) {
              final label = ['أ', 'ب', 'ج', 'د'][index];
              final percent = results[index] ?? 0;
              final isHidden = hiddenIndices.contains(index);
              
              if (isHidden) return const SizedBox.shrink();

              return Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text('%$percent', 
                    style: const TextStyle(
                      fontSize: 12, 
                      fontWeight: FontWeight.bold,
                      color: Colors.white70
                    )
                  ),
                  const SizedBox(height: 8),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(4),
                    child: Stack(
                      alignment: Alignment.bottomCenter,
                      children: [
                        Container(
                          width: 30,
                          height: 120,
                          color: Colors.white12,
                        ),
                        AnimatedContainer(
                          duration: const Duration(milliseconds: 1200),
                          curve: Curves.easeOutCubic,
                          width: 30,
                          height: percent.toDouble() * 1.2, // scale to fit 120 height
                          decoration: const BoxDecoration(
                            gradient: LinearGradient(
                              begin: Alignment.topCenter,
                              end: Alignment.bottomCenter,
                                colors: [Colors.orangeAccent, Colors.orange]
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(label, 
                    style: const TextStyle(
                      fontFamily: 'Kufi', 
                      fontSize: 18, 
                      fontWeight: FontWeight.bold,
                      color: Color(0xFFFFD700)
                    )
                  ),
                ],
              );
            }),
          ),
        ),
        actions: [
          CupertinoDialogAction(
            child: const Text('شكراً للجمهور', style: TextStyle(fontFamily: 'Kufi')),
            onPressed: () => Navigator.pop(context),
          ),
        ],
      ),
    );
  }

  void _usePhone() async {
    if (userGlobal.hasUsedPhone || isAnswering) return;

    if (await _deductCoins(10)) {
      // Logic: 75% chance of correct answer if visible
      final correctIndex = widget.listQuiz[0].correctRepNum - 1;
      List<int> visibleIndices = [0, 1, 2, 3]
          ..removeWhere((i) => hiddenIndices.contains(i));
      
      int suggestionIndex;
      // Values: 40, 50, 60, 70, 80, 90, 100
      final List<int> confidenceLevels = [40, 50, 60, 70, 80, 90, 100];
      int confidence = confidenceLevels[DateTime.now().millisecond % confidenceLevels.length];
      
      // Randomly decide if the friend is correct (75% chance)
      bool isCorrectSuggestion = (new DateTime.now().millisecond % 100) < 75;
      
      if (isCorrectSuggestion && !hiddenIndices.contains(correctIndex)) {
        suggestionIndex = correctIndex;
      } else {
        // Pick a random visible wrong answer
        List<int> visibleWrong = visibleIndices..remove(correctIndex);
        if (visibleWrong.isNotEmpty) {
          suggestionIndex = visibleWrong[new DateTime.now().millisecond % visibleWrong.length];
        } else {
          suggestionIndex = correctIndex; // fallback
        }
      }

      setState(() {
        userGlobal.hasUsedPhone = true;
      });

      HapticFeedback.mediumImpact();
      _showPhoneDialog(suggestionIndex, confidence);
    }
  }

  void _showPhoneDialog(int index, int confidence) {
    bool isCalling = true;
    final labels = ['أ', 'ب', 'ج', 'د'];
    final answerText = currentAnswers[index];

    showCupertinoDialog(
      context: context,
      builder: (context) => _PhoneCallDialogContent(
        confidence: confidence,
        answerLabel: labels[index],
        answerText: answerText,
      ),
    );
  }
  


  void _showCoinWarning() {
    showCupertinoDialog(
      context: context,
      builder: (context) => CupertinoAlertDialog(
        title: const Text('تحذير', style: TextStyle(fontFamily: 'Kufi')),
        content: const Text(
          'تحتاج قيمة 10 عملات لاستخدام هذه الميزة',
          style: TextStyle(fontFamily: 'Kufi'),
        ),
        actions: [
          CupertinoDialogAction(
            isDefaultAction: true,
            onPressed: () => Navigator.pop(context),
            child: const Text('إغلاق', style: TextStyle(fontFamily: 'Kufi')),
          ),
        ],
      ),
    );
  }
  void _showErrorDialog(String message) {
    showCupertinoDialog(
      context: context,
      builder: (context) => CupertinoAlertDialog(
        title: const Text('خطأ', style: TextStyle(fontFamily: 'Kufi')),
        content: Text(message, style: const TextStyle(fontFamily: 'Kufi')),
        actions: [
          CupertinoDialogAction(
            isDefaultAction: true,
            onPressed: () => Navigator.pop(context),
            child: const Text('إغلاق', style: TextStyle(fontFamily: 'Kufi')),
          ),
        ],
      ),
    );
  }

  void _showResults() async {
    userGlobal.pauseAudio();
    
    // ✅ Save exam results to backend for statistics
    final String uID = userGlobal.getUserInfo().getUserID();
    if (uID != '/' && uID.isNotEmpty) {
      // Construct exam schema in the same format as trimesterWidget / backend expects:
      // season.courseKey.trimKey.examNum  e.g. "2021-2022.arab.first_trim.1"
      final String season = userGlobal.getSeason();
      final courseNameConvertisor _converter = courseNameConvertisor();
      final String cCourseName = _converter.convCourseName(userGlobal.getExamName());
      final String cTrim = _converter.convTrim(userGlobal.getTrimester());
      final String examSchema = '$season.$cCourseName.$cTrim.${userGlobal.getExamNum()}.attempt${userGlobal.getAttemptNum()}';
      print('saveExam schema: $examSchema');
      bool saved = await _quizService.saveExam(uID, examSchema, widget.userDet.getScore());
      if (!saved) {
        _showErrorDialog('فشل حفظ نتائج الإختبار. يرجى المحاولة مجدداً.');
        return; // Don't proceed if save failed
      }
    }
    
    // Deduct 4 coins when ending the game (finished all questions)
    _coinsController.incrementCoins(-4);
    if (uID != '/' && uID.isNotEmpty) {
      await _quizService.setUserCoins(uID, -4);
    }

    List<resultWidget> showResultList = userGlobal.getUserInwserList().map((ans) {
      return resultWidget(ans.questionText, ans.userInwserQuestion, ans.correInwser);
    }).toList();

    Navigator.pushReplacement(
      context,
      CupertinoPageRoute(
        builder: (context) => ShowResultWidget(resultWidgets: showResultList, scoreExam: widget.userDet.getScore()),
      ),
    );
  }

  @override
  void dispose() {
    _questionTimer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final currentQuestion = widget.listQuiz[0];
    final questionNumber = 11 - widget.listQuiz.length;

    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color(0xFF032154), // Dark blue top
              Color(0xFF010842), // Darker blue bottom
            ],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              _buildHeader(questionNumber),
              const Spacer(),
              _buildQuestionBox(currentQuestion.questionText),
              const Spacer(),
              _buildLifelines(),
              const SizedBox(height: 25),
              _buildAnswersGrid(),
              const SizedBox(height: 30),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTimerArc() {
    final double progress = _timeLeft / _totalSeconds;
    Color timerColor;
    if (_timeLeft > 20) {
      timerColor = Colors.greenAccent;
    } else if (_timeLeft > 10) {
      timerColor = Colors.orange;
    } else {
      timerColor = Colors.redAccent;
    }

    return SizedBox(
      width: 52,
      height: 52,
      child: Stack(
        alignment: Alignment.center,
        children: [
          // Background ring
          SizedBox(
            width: 52,
            height: 52,
            child: CircularProgressIndicator(
              value: 1.0,
              strokeWidth: 4,
              valueColor: AlwaysStoppedAnimation<Color>(Colors.white12),
            ),
          ),
          // Foreground arc
          SizedBox(
            width: 52,
            height: 52,
            child: CircularProgressIndicator(
              value: progress,
              strokeWidth: 4,
              strokeCap: StrokeCap.round,
              valueColor: AlwaysStoppedAnimation<Color>(timerColor),
            ),
          ),
          // Seconds text
          Text(
            '$_timeLeft',
            style: TextStyle(
              color: timerColor,
              fontSize: 15,
              fontWeight: FontWeight.bold,
              fontFamily: 'SF Pro Display',
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHeader(int questionNumber) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      child: Column(
        children: [
          // ── Row 1: Actions ─────────────────────────────────────
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              IconButton(
                icon: const Icon(CupertinoIcons.multiply, color: Colors.white, size: 28),
                onPressed: () async {
                  _questionTimer?.cancel();
                  userGlobal.pauseAudio();
                  _coinsController.incrementCoins(-4);
                  final String uID = userGlobal.getUserInfo().getUserID();
                  if (uID != '/' && uID.isNotEmpty) {
                    _quizService.setUserCoins(uID, -4);
                  }
                  Navigator.pop(context);
                },
              ),
              IconButton(
                icon: Icon(
                  userGlobal.isMuted
                      ? CupertinoIcons.speaker_slash_fill
                      : CupertinoIcons.speaker_2_fill,
                  color: Colors.white,
                  size: 24,
                ),
                onPressed: () => setState(() => userGlobal.toggleAudio()),
              ),
            ],
          ),

          const SizedBox(height: 8),

          // ── Row 2: Status Indicators ───────────────────────────
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              // Coins (Left)
              Obx(() => SizedBox(
                width: 90,
                child: Container(
                  padding: const EdgeInsets.symmetric(vertical: 8),
                  decoration: BoxDecoration(
                    color: Colors.black26,
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: const Color(0xFFFFD700).withOpacity(0.3)),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const FaIcon(FontAwesomeIcons.coins, color: Color(0xFFFFD700), size: 16),
                      const SizedBox(width: 8),
                      Text(
                        '${_coinsController.coins.value}',
                        style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontFamily: 'SF Pro Display',
                          fontSize: 16,
                        ),
                      ),
                    ],
                  ),
                ),
              )),

              // Timer (Center)
              _buildTimerArc(),

              // Question # (Right)
              SizedBox(
                width: 90,
                child: _buildMoneyLadder(questionNumber),
              ),
            ],
          ),
          const SizedBox(height: 10),
        ],
      ),
    );
  }



  Widget _buildMoneyLadder(int current) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 8),
      decoration: BoxDecoration(
        color: Colors.black26,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.orange.withOpacity(0.5)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(CupertinoIcons.layers_fill, color: Colors.orange, size: 16),
          const SizedBox(width: 8),
          Text(
            '$current / 10',
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
              fontFamily: 'SF Pro Display',
              fontSize: 16,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLifelines() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        _buildLifelineCircle(
          '50:50', 
          CupertinoIcons.divide_circle, 
          isUsed: userGlobal.hasUsed5050,
          onTap: _use5050,
        ),
        const SizedBox(width: 20),
        _buildLifelineCircle(
          '👥', 
          CupertinoIcons.person_3_fill,
          isUsed: userGlobal.hasUsedAudience,
          onTap: _useAudience,
        ),
        const SizedBox(width: 20),
        _buildLifelineCircle(
          '📞', 
          CupertinoIcons.phone_fill,
          isUsed: userGlobal.hasUsedPhone,
          onTap: _usePhone,
        ),
      ],
    );
  }

  Widget _buildLifelineCircle(String label, IconData icon, {bool isUsed = false, VoidCallback? onTap}) {
    return GestureDetector(
      onTap: isUsed ? null : onTap,
      child: Column(
        children: [
          Container(
            width: 50,
            height: 50,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(
                color: isUsed ? Colors.white10 : Colors.white24, 
                width: 2
              ),
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: isUsed 
                  ? [Colors.black54, Colors.black87]
                  : [const Color(0xFF032154), const Color(0xFF010842)],
              ),
            ),
            child: Stack(
              alignment: Alignment.center,
              children: [
                Icon(
                  icon, 
                  color: isUsed ? Colors.white24 : Colors.white70, 
                  size: 24
                ),
                if (isUsed)
                  const Icon(
                    CupertinoIcons.multiply, 
                    color: Colors.redAccent, 
                    size: 40
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildQuestionBox(String text) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10),
      child: CustomPaint(
        painter: MillionaireHexagonPainter(
          color: const Color(0xFF010842),
          borderColor: CupertinoColors.systemOrange.withOpacity(0.8),
          borderWidth: 3.0,
          showGlow: true,
        ),
        child: Container(
          width: double.infinity,
          height: 140,
          alignment: Alignment.center,
          padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 20),
          child: SingleChildScrollView(
            child: Text(
              text,
              textAlign: TextAlign.center,
              textDirection: TextDirection.rtl,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 22,
                fontWeight: FontWeight.bold,
                fontFamily: 'Kufi',
                height: 1.4,
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildAnswersGrid() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10),
      child: Column(
        children: [
          Row(
            children: [
              Expanded(child: _buildAnswerButton(0)),
              const SizedBox(width: 4),
              Expanded(child: _buildAnswerButton(1)),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(child: _buildAnswerButton(2)),
              const SizedBox(width: 4),
              Expanded(child: _buildAnswerButton(3)),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildAnswerButton(int index) {
    Color bgColor = const Color(0xFF010842);
    Color borderColor = Colors.white54;
    bool showGlow = false;

    if (selectedIndex == index) {
      bgColor = Colors.orange.shade900.withOpacity(0.3);
      borderColor = Colors.orange;
      showGlow = true;
    }

    if (showCorrect) {
      if (index == revealedCorrectIndex) {
        bgColor = Colors.green.shade900.withOpacity(0.4);
        borderColor = Colors.greenAccent;
        showGlow = true;
      } else if (index == selectedIndex) {
        bgColor = Colors.red.shade900.withOpacity(0.4);
        borderColor = Colors.redAccent;
        showGlow = true;
      }
    }

    if (hiddenIndices.contains(index)) {
      return const SizedBox.shrink();
    }

    final label = ['أ', 'ب', 'ج', 'د'][index];

    return GestureDetector(
      onTap: () => _handleAnswer(index),
      child: CustomPaint(
        painter: MillionaireHexagonPainter(
          color: bgColor,
          borderColor: borderColor,
          borderWidth: 2.0,
          showGlow: showGlow,
        ),
        child: Container(
          height: 100, // Increased height for better text capacity
          alignment: Alignment.center,
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
          child: SingleChildScrollView(
            physics: const BouncingScrollPhysics(),
            child: RichText(
              textAlign: TextAlign.center,
              textDirection: TextDirection.rtl,
              text: TextSpan(
                children: [
                  TextSpan(
                    text: '$label: ',
                    style: const TextStyle(
                      color: Color(0xFFFFD700), // Gold for the label
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      fontFamily: 'Kufi',
                    ),
                  ),
                  TextSpan(
                    text: currentAnswers[index],
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                      fontFamily: 'Kufi',
                      height: 1.3,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _PhoneCallDialogContent extends StatefulWidget {
  final int confidence;
  final String answerLabel;
  final String answerText;
  const _PhoneCallDialogContent({
    Key? key,
    required this.confidence,
    required this.answerLabel,
    required this.answerText,
  }) : super(key: key);
  @override
  __PhoneCallDialogContentState createState() => __PhoneCallDialogContentState();
}
class __PhoneCallDialogContentState extends State<_PhoneCallDialogContent> {
  bool isCalling = true;
  Timer? _ringTimer;
  Timer? _soundTimer;
  @override
  void initState() {
    super.initState();
    // Stop background music and play ring sound
    _playRingSound();
    // Haptic vibration during ringing
    _ringTimer = Timer.periodic(const Duration(milliseconds: 1000), (timer) {
      if (isCalling) {
        HapticFeedback.vibrate();
      } else {
        timer.cancel();
      }
    });
    // Auto-transition after 6 seconds (synced with ring sound)
    Future.delayed(const Duration(milliseconds: 10000), () {
      if (mounted) {
        setState(() {
          isCalling = false;
        });
        _ringTimer?.cancel();
        HapticFeedback.lightImpact();
      }
    });
  }

  void _playRingSound() {
    // Switch from loop mode to prevent ring sound from repeating
    userGlobal.player.stop();
    userGlobal.player.setReleaseMode(ReleaseMode.release);
    userGlobal.player.play(AssetSource('music/PhoneDialAndRingSound.mp3'));
    // After 10 seconds, restore loop mode and replay background music
    _soundTimer = Timer(const Duration(seconds: 10), () {
      userGlobal.player.stop();
      userGlobal.player.setReleaseMode(ReleaseMode.loop);
      userGlobal.playAudio(); // playAudio() replays from scratch (resume() won't work after stop)
    });
  }

  @override
  void dispose() {
    _ringTimer?.cancel();
    _soundTimer?.cancel();
    // Restore background music if dialog is dismissed early
    userGlobal.player.stop();
    userGlobal.player.setReleaseMode(ReleaseMode.loop);
    userGlobal.playAudio(); // replays from scratch
    super.dispose();
  }
  @override
  Widget build(BuildContext context) {
    if (isCalling) {
      return CupertinoAlertDialog(
        content: SizedBox(
          width: 340, // Expanded width
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const SizedBox(height: 20),
              // Pulsing avatar
              TweenAnimationBuilder<double>(
                key: UniqueKey(),
                tween: Tween(begin: 1.0, end: 1.2),
                duration: const Duration(milliseconds: 800),
                builder: (context, value, child) {
                  return Transform.scale(
                    scale: value,
                    child: Container(
                      width: 90,
                      height: 90,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: CupertinoColors.activeGreen.withOpacity(0.2),
                        border: Border.all(color: CupertinoColors.activeGreen, width: 2),
                      ),
                      child: const Icon(CupertinoIcons.person_fill, size: 45, color: Colors.white70),
                    ),
                  );
                },
              ),
              const SizedBox(height: 35),
               
              const Text(
                'الإتصال بصديق',
                style: TextStyle(fontFamily: 'Kufi', fontSize: 20, fontWeight: FontWeight.bold),
                textAlign: TextAlign.center,
                textDirection: TextDirection.rtl,
              ),
              const SizedBox(height: 12),
              const Text(
                'جاري الإتصال...',
                style: TextStyle(fontFamily: 'Kufi', fontSize: 15, color: Colors.white54),
                textAlign: TextAlign.center,
                textDirection: TextDirection.rtl,
              ),
              const SizedBox(height: 15),
            ],
          ),
        ),
      );
    }
    return CupertinoAlertDialog(
      title: Center(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: const [
            Text('الإتصال بصديق', style: TextStyle(fontFamily: 'Kufi')),
            SizedBox(width: 8),
            Icon(CupertinoIcons.phone_fill, color: Colors.green),
          ],
        ),
      ),
      content: Padding(
        padding: const EdgeInsets.only(top: 15),
        child: Text(
            'أهلاً! أنا متأكد بنسبة ${widget.confidence}% أن الإجابة الصحيحة هي:\n\n'
            '(${widget.answerLabel}) ${widget.answerText}',
            style: const TextStyle(fontFamily: 'Kufi'),
            textDirection: TextDirection.rtl,
          ),
      ),
      actions: [
        CupertinoDialogAction(
          child: const Text(
                'شكراً يا صديقي',
                style: TextStyle(fontFamily: 'Kufi'),
              ),
          onPressed: () => Navigator.pop(context),
        ),
      ],
    );
  }
}
