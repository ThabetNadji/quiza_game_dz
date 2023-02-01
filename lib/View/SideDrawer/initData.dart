import 'package:flutter/material.dart';
import './entry.dart';

class InitData {
  late List<Entry> data;

  List getData(BuildContext context) {
    return data = <Entry>[
      Entry(
        //'التعليم المتوسط',
        '                  التعليم المتوسط               ',
        <Widget>[],
      ),
    ];
  }

  //final List<Entry> data =
}
