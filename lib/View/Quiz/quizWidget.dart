import 'dart:async';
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
  late List<String> currentAnswers;
  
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

  void _showResults() {
    userGlobal.pauseAudio();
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
  Widget build(BuildContext context) {
    final currentQuestion = widget.listQuiz[0];
    final questionNumber = 11 - widget.listQuiz.length;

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

  Widget _buildHeader(int questionNumber) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          IconButton(
            icon: const Icon(CupertinoIcons.multiply, color: Colors.white, size: 28),
            onPressed: () {
              userGlobal.pauseAudio();
              Navigator.pop(context);
            },
          ),
          _buildMoneyLadder(questionNumber),
          IconButton(
            icon: Icon(
              userGlobal.isMuted ? CupertinoIcons.speaker_slash_fill : CupertinoIcons.speaker_2_fill,
              color: Colors.white,
              size: 24,
            ),
            onPressed: () {
              setState(() {
                userGlobal.toggleAudio();
              });
            },
          ),
        ],
      ),
    );
  }

  Widget _buildMoneyLadder(int current) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      decoration: BoxDecoration(
        color: Colors.black26,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.orange.withOpacity(0.5)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(CupertinoIcons.layers_fill, color: Colors.orange, size: 16),
          const SizedBox(width: 8),
          Text(
            '$current / 10',
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
              fontFamily: 'SF Pro Display',
              fontSize: 18,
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
        _buildLifelineCircle('50:50', CupertinoIcons.divide_circle),
        const SizedBox(width: 20),
        _buildLifelineCircle('👥', CupertinoIcons.person_3_fill),
        const SizedBox(width: 20),
        _buildLifelineCircle('📞', CupertinoIcons.phone_fill),
      ],
    );
  }

  Widget _buildLifelineCircle(String label, IconData icon) {
    return Column(
      children: [
        Container(
          width: 50,
          height: 50,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(color: Colors.white24, width: 2),
            gradient: const LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [Color(0xFF032154), Color(0xFF010842)],
            ),
          ),
          child: Center(child: Icon(icon, color: Colors.white70, size: 24)),
        ),
      ],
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
            child: Text(
              currentAnswers[index],
              textAlign: TextAlign.center,
              textDirection: TextDirection.rtl,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 14,
                fontWeight: FontWeight.bold,
                fontFamily: 'Kufi',
                height: 1.3,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
