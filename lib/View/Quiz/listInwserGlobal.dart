// ignore: library_names
library listIwnserGlobal;

import 'package:quiz_game_dz/Model/userInwser.dart';

List<userInwser> userInwserList = <userInwser>[];

addNewInwser(x) {
  userInwserList.add(x);
}

getUserInwserList() {
  return userInwserList;
}
