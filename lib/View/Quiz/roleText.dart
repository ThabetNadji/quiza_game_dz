import 'package:flutter/material.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:flutter/src/widgets/placeholder.dart';

import '../../main/CurvePainter.dart';

class roleText extends StatelessWidget {
  const roleText({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Text('1- ' 'كل إختبار يتكون من 10 أسئلة',
            textDirection: TextDirection.rtl,
            style: TextStyle(
                fontSize: MediaQuery.of(context).size.height * 0.012,
                color: Colors.black,
                fontFamily: 'Kufi',
                fontWeight: FontWeight.bold)),
        Text('2- ' 'كل سؤال لديه أربعة أجوبة مقترحة',
            textDirection: TextDirection.rtl,
            style: TextStyle(
                fontSize: MediaQuery.of(context).size.height * 0.012,
                color: Colors.black,
                fontFamily: 'Kufi',
                fontWeight: FontWeight.bold)),
        Text(
            '3- '
            'من بين الأربعة أجوبة المقترحة لكل سؤال, توجد إجابة واحدة فقط صحيحة',
            textDirection: TextDirection.rtl,
            style: TextStyle(
                fontSize: MediaQuery.of(context).size.height * 0.012,
                color: Colors.black,
                fontFamily: 'Kufi',
                fontWeight: FontWeight.bold)),
        Text('4- ' 'كل إجابة صحيحة تحسب 2+ نقطة ',
            textDirection: TextDirection.rtl,
            style: TextStyle(
                fontSize: MediaQuery.of(context).size.height * 0.012,
                color: Color.fromARGB(255, 3, 103, 6),
                fontFamily: 'Kufi',
                fontWeight: FontWeight.bold)),
        Text('5- ' 'كل اجابة خاطئة تحتسب 0  نقطة',
            textDirection: TextDirection.rtl,
            style: TextStyle(
                fontSize: MediaQuery.of(context).size.height * 0.012,
                color: Color.fromARGB(255, 242, 20, 4),
                fontFamily: 'Kufi',
                fontWeight: FontWeight.bold)),
        Text(
            '6- '
            'إذا كنت غير متؤكد من الإجابة الصحيحة فلا تقم بالإجابة على السؤال و إنتقل الى السؤال الموالي مباشرة ',
            textDirection: TextDirection.rtl,
            style: TextStyle(
                fontSize: MediaQuery.of(context).size.height * 0.012,
                color: Colors.orange,
                fontFamily: 'Kufi',
                fontWeight: FontWeight.bold)),
        Text(
            '7- '
            'إذا قمت بالإجابة على سؤال ما و إنتقلت الى السؤال الموالي فلا يمكنك العودة الى السؤال السابق',
            textDirection: TextDirection.rtl,
            style: TextStyle(
                fontSize: MediaQuery.of(context).size.height * 0.012,
                color: Colors.black,
                fontFamily: 'Kufi',
                fontWeight: FontWeight.bold)),
        Text(''),
        Center(
          child: Text('بالــتوفــيق',
              style: TextStyle(
                  fontSize: MediaQuery.of(context).size.height * 0.022,
                  color: Color.fromARGB(255, 3, 103, 6),
                  fontFamily: 'Kufi',
                  fontWeight: FontWeight.bold)),
        ),
        SizedBox(
          width: MediaQuery.of(context).size.width / 1.25,
          //height: 5, //Use of SizedBox
          child: CustomPaint(
            size: const Size(200, 3),
            painter: CurvePainter(),
          ),
        )
      ],
    );
  }
}
