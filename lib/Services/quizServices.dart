import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:quiz_game_dz/Model/Trimester.dart';
import 'package:quiz_game_dz/Model/question.dart';
import 'package:quiz_game_dz/Model/users.dart';
import 'package:quiz_game_dz/Services/courseNameConvertisor.dart';

import 'package:quiz_game_dz/View/Quiz/userGlobal.dart' as userGlobal;

// ignore: camel_case_types
class quizServices {
  //springquizappapi-production.up.railway.app  <== original url --->
  //springquizappapi-production <== main url
  late String publicUrl = 'https://quiz-examens-dz.onrender.com/';
  late String dash = '/';
  DateTime now = DateTime.now();
  //String publicUrl = '';
  String railwaylURL_1 = 'https://springquizappapi-production.up.railway.app/';
  String railwaylURL_2 = 'https://quizgamedz-production.up.railway.app/';
  courseNameConvertisor convert = courseNameConvertisor();
  quizServices() {
    /* if (now.day <= 15) {
      // 1 -> 15 use url from thabt.n___@u___.dz
      publicUrl = railwaylURL_1;
    } else {
      // 16 -> 31 use url from jon__@___.com
      publicUrl = railwaylURL_2;
    }*/
  }
  Future getExames(String course, String trim) async {
    String _getExamensUrl = 'getExamens/';
    courseNameConvertisor convert = courseNameConvertisor();
    String courseNameConv = convert.convCourseName(course);
    String trimConv = convert.convTrim(trim);

    String getExameslUrl =
        '$publicUrl$_getExamensUrl$courseNameConv$dash$trimConv';
    int i = 0;
    final uri = Uri.parse(getExameslUrl);
    var resp = await http.get(uri);
    var jsonData = jsonDecode(resp.body);

    List<Trimester> listTrim = [];
    for (var t in jsonData) {
      i = i + 1;
      Trimester tr = Trimester();
      tr.setTrim(t);
      listTrim.add(tr);
    }
    return i;
  }

  Future getQuestion(String examNum, String questionNum, String _courseName,
      String _trim) async {
    String _getQuestionUrl = 'getQuestion/';
    question _question = question(); // create a new instance of question
    String courseNameConv = convert.convCourseName(_courseName);
    String trimConv = convert.convTrim(_trim);
    String getQuestionUrl =
        '$publicUrl$_getQuestionUrl$courseNameConv$dash$trimConv$dash$examNum$dash$questionNum';
    final Uri urlGetQuestionUrl = Uri.parse(getQuestionUrl);
    var resp = await http.get(urlGetQuestionUrl); //  1
    if (resp.statusCode == 200) {
      String body = utf8.decode(resp.bodyBytes);
      _question.setQuestion(jsonDecode(body));
      return _question;
    } else {
      return false;
    }
  }

  Future getListQuestion(
      String examNum, String _courseName, String _trim) async {
    // ignore: no_leading_underscores_for_local_identifiers
    String _getListQuestion = 'getListQuestion/';
    question _question = question();
    List<question> _listQuestion = <question>[];
    List listQuestion = [];
    String courseNameConv = convert.convCourseName(_courseName);
    String trimConv = convert.convTrim(_trim);

    String getListQuestionUrl =
        '$publicUrl$_getListQuestion$courseNameConv$dash$trimConv$dash$examNum';
    final Uri urlGetQuestionUrl = Uri.parse(getListQuestionUrl);
    var resp = await http.get(urlGetQuestionUrl);

    if (resp.statusCode == 200) {
      String body = utf8.decode(resp.bodyBytes);
      listQuestion = jsonDecode(body); // key
    }
    return List<Map<String, dynamic>>.from(
        jsonDecode(utf8.decode(resp.bodyBytes)));
  }

  Future userIsExist(String userID) async {
    String uerIsExist = 'userIsExist/';
    String getUserIsExist = '$publicUrl$uerIsExist$userID';
    final Uri urlGetQuestionUrl = Uri.parse(getUserIsExist);
    var resp = await http.get(urlGetQuestionUrl);
    String body = utf8.decode(resp.bodyBytes);
    users us = users();
    us.setUser(jsonDecode(body));
    return us;
  }

  Future<void> addNewUser(String userID, String userName) async {
    String saveUser = 'addUser/';
    String addUser = '$publicUrl$saveUser$userID$dash$userName';
    final Uri urlGetQuestionUrl = Uri.parse(addUser);
    try {
      await http.get(urlGetQuestionUrl);
    } catch (e) {
      print("Add user error: $e");
    }
  }

  Future<void> updateScore(String userID, int score) async {
    String _updateScore = 'upDateScore/';
    String upDateScoreUrl = '$publicUrl$_updateScore$userID$dash$score';
    final Uri urlUpDateScoreUrl = Uri.parse(upDateScoreUrl);
    try {
      await http.get(urlUpDateScoreUrl);
    } catch (e) {
      print("Update score error: $e");
    }
  }

  Future<bool> saveExam(String userID, String examSchema, int score) async {
    String saveExamPrefix = 'saveExam/';
    String saveExamUr = '$publicUrl$saveExamPrefix$userID$dash$examSchema$dash$score';
    print("saveExamURL: $saveExamUr");
    
    final Uri urlSaveExamUr = Uri.parse(saveExamUr);
    try {
      var resp = await http.post(urlSaveExamUr);
      if (resp.statusCode == 200) {
        print('exam saved successfully');
        return true;
      } else {
        print('Failed to save exam. Status code: ${resp.statusCode}');
        return false;
      }
    } catch (e) {
      print("Save exam error: $e");
      return false;
    }
  }

  Future getSeason() async {
    String getSeason = 'getSeason/';
    String getSeasonUrl = '$publicUrl$getSeason';
    final Uri urlGetSeasonUrl = Uri.parse(getSeasonUrl);
    var resp = await http.get(urlGetSeasonUrl);
    var jsonData = jsonDecode(resp.body);
    return jsonData;
  }

  Future examIsPassed(String userID, String schema) async {
    String examIsExist = 'examIsExist/';
    String _examIsExist = '$publicUrl$examIsExist$userID$dash$schema';
    final Uri urlExamIsExist = Uri.parse(_examIsExist);
    var resp = await http.get(urlExamIsExist);
    var jsonData = jsonDecode(resp.body);
    return jsonData;
  }

  //  ---------- statistic functions ---------------
  //global number of exam in a trim -> x for specific user
  Future getExamNumberOfTrim(String userID, String trim) async {
    String getExamNumberOfTrim = 'getExamNumberOfTrim/';
    String _getExamNumberOfTrim =
        '$publicUrl$getExamNumberOfTrim$userID$dash$trim';
    final uri = Uri.parse(_getExamNumberOfTrim);
    var resp = await http.get(uri);
    var jsonData = jsonDecode(resp.body);
    return jsonData;
  }

//global number of exam in a trim -> y
  Future getNumberOfExamsInTrim(String trim) async {
    String getNumberOfExamsInTrim = 'getNumberOfExamsInTrim/';
    String _getNumberOfExamsInTrim = '$publicUrl$getNumberOfExamsInTrim$trim';
    final uri = Uri.parse(_getNumberOfExamsInTrim);
    var resp = await http.get(uri);
    var jsonData = jsonDecode(resp.body);
    return jsonData;
  }

  //get score of a trim in specific user -> xy for specific user
  Future getScoreOfTrim(String userID, String trim) async {
    String getScoreOfTrim = 'getScoreOfTrim/';
    String _getScoreOfTrim = '$publicUrl$getScoreOfTrim$userID$dash$trim';
    final uri = Uri.parse(_getScoreOfTrim);
    var resp = await http.get(uri);
    var jsonData = jsonDecode(resp.body);
    return jsonData;
  }

  // get userCoins
  Future getUserCoins(String userID) async {
    String getUserCoins = 'getUserCoins/';
    // ignore: no_leading_underscores_for_local_identifiers
    String _getUserCoins = '$publicUrl$getUserCoins$userID';
    final uri = Uri.parse(_getUserCoins);
    var resp = await http.get(uri);
    var jsonData = jsonDecode(resp.body);
    print('getUserCoins Result ---------------------');
    print(jsonData);
    return jsonData;
  }

// set Coins
  setUserCoins(String userID, int coins) async {
    String setUserCoins = 'setUserCoins/';
    // ignore: no_leading_underscores_for_local_identifiers
    String _setUserCoins = '$publicUrl$setUserCoins$userID$dash$coins';
    final Uri uri = Uri.parse(_setUserCoins);
    //http.post(urlUpDateScoreUrl);
    var resp = await http.get(uri);
    var jsonData = jsonDecode(resp.body);
    print('setUserCoins Result ---------------------');
    print(jsonData);
    return jsonData;
  }

  // Calculate the trimester mastery score based on the "Average of 2 Attempts" rule
  Future<Map<String, dynamic>> calculateTrimMastery(String userID, String trim) async {
    final String season = userGlobal.getSeason();
    // Internal keys used by courseNameConvertisor
    final List<String> subjects = [
      'arab', 'math', 'science', 'islam', 'madania', 
      'geo_hes', 'fr', 'eng', 'phy', 'info'
    ];
    
    double totalTrimScore = 0;
    int completedExamsCount = 0;
    int totalExamsPossible = 0;

    // We execute checks in parallel for better performance
    List<Future> futures = [];
    
    for (String subjectKey in subjects) {
      // most subjects have up to 3 exams
      for (int i = 1; i <= 3; i++) {
        String baseSchema = '$season.$subjectKey.$trim.$i';
        futures.add(Future(() async {
          final s1 = await examIsPassed(userID, '$baseSchema.attempt1');
          final s2 = await examIsPassed(userID, '$baseSchema.attempt2');
          
          if (s1 != -1 || s2 != -1) {
            completedExamsCount++;
            if (s1 != -1 && s2 != -1) {
              // Rule: Average of both attempts
              totalTrimScore += (s1 + s2) / 2.0;
            } else {
              // Rule: Use the one attempt that exists
              totalTrimScore += (s1 != -1 ? s1 : s2).toDouble();
            }
          }
        }));
      }
    }

    await Future.wait(futures);
    
    // We also need to know the total number of exams available to calculate max score
    // but getNumberOfExamsInTrim('first_trim') already returns the total number of exams available
    // for all subjects combined (usually 30).
    final totalExamsInTrimester = await getNumberOfExamsInTrim(trim);
    totalExamsPossible = totalExamsInTrimester * 20;

    return {
      'score': totalTrimScore,
      'max': totalExamsPossible,
      'count': completedExamsCount,
    };
  }
}
