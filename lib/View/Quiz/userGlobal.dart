// ignore: library_names
library userGlobal;

import 'package:audioplayers/audioplayers.dart';
import 'package:flutter_facebook_auth/flutter_facebook_auth.dart';
import 'package:quiz_game_dz/Model/userInwser.dart';
import 'package:quiz_game_dz/Model/users.dart';

List<userInwser> userAnwserList = <userInwser>[];
late users userInfo = new users();
late String examName;
late String trimester;
late String examNum;
late String season;
int attemptNum = 1;
late bool? isLoginWithGoogle = false;
late bool isLoginWithFacebook = false;
late AccessToken _accessToken;
final player = AudioPlayer();
bool isMuted = false;
bool hasUsed5050 = false;
bool hasUsedAudience = false;
bool hasUsedPhone = false;

void initAudio() {
  player.setReleaseMode(ReleaseMode.loop);
  hasUsed5050 = false;
  hasUsedAudience = false;
  hasUsedPhone = false;
}

void playAudio() {
  if (!isMuted) {
    player.play(AssetSource("music/WhoWillWinTheMillionSound.mp3"));
  }
}

void pauseAudio() {
  player.pause();
}

void resumeAudio() {
  if (!isMuted) {
    player.resume();
  }
}

void toggleAudio() {
  isMuted = !isMuted;
  if (isMuted) {
    player.pause();
  } else {
    player.resume();
  }
}

getFacebookAccessToken() {
  return _accessToken;
}

setFacebookAccessToken(act) {
  _accessToken = act;
}

getIsLoginWithGoogle() {
  return isLoginWithGoogle;
}

setIsLoginWithGoogle(bool? b) {
  isLoginWithGoogle = b;
}

getIsLoginWithFacebook() {
  return isLoginWithFacebook;
}

setIsLoginWithFacebook(bool b) {
  isLoginWithFacebook = b;
}

// geters and seters for name ,trimester ,season

// name
getExamName() {
  return examName;
}

setExamName(String name) {
  examName = name;
}

// trimester
getTrimester() {
  return trimester;
}

setTrimester(String trim) {
  trimester = trim;
}

// examNum
getExamNum() {
  return examNum;
}

setExamNum(String _num) {
  examNum = _num;
}

// attemptNum
getAttemptNum() {
  return attemptNum;
}

setAttemptNum(int num) {
  attemptNum = num;
}

// userAnwser
addNewAnwser(x) {
  userAnwserList.add(x);
}

List<userInwser> getUserInwserList() {
  return userAnwserList;
}

setUserInwserList(emplyList) {
  userAnwserList = emplyList;
}

// season
getSeason() {
  return season;
}

setSeason(String _season) {
  season = _season;
}

// userInfo
users getUserInfo() {
  return userInfo;
}

setUserInfo(users u) {
  userInfo = u;
}
