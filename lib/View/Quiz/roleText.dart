import 'package:flutter/cupertino.dart';
import 'package:quiz_game_dz/design_system/ios_theme.dart';

import '../../main/CurvePainter.dart';

class RoleText extends StatelessWidget {
  const RoleText({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = CupertinoTheme.brightnessOf(context) == Brightness.dark;
    final primaryColor = isDark ? IOSTheme.darkTextPrimary : IOSTheme.lightTextPrimary;

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        _buildRuleItem(context, '1- کل إختبار يتكون من 10 أسئلة', primaryColor),
        _buildRuleItem(context, '2- کل سؤال لديه أربعة أجوبة مقترحة', primaryColor),
        _buildRuleItem(context, '3- من بين الأربعة أجوبة المقترحة لكل سؤال, توجد إجابة واحدة فقط صحيحة', primaryColor),
        _buildRuleItem(context, '4- کل إجابة صحيحة تحسب 2+ نقطة', CupertinoColors.systemGreen),
        _buildRuleItem(context, '5- کل اجابة خاطئة تحتسب 0 نقطة', CupertinoColors.systemRed),
        /* _buildRuleItem(context, '6- إذا كنت غير متؤكد من الإجابة الصحيحة فلا تقم بالإجابة على السؤال و إنتقل الى السؤال الموالي مباشرة', CupertinoColors.systemOrange), */
        _buildRuleItem(context, '7- إذا قمت بالإجابة على سؤال ما و إنتقلت الى السؤال الموالي فلا يمكنك العودة الى السؤال السابق', primaryColor),
        /* const SizedBox(height: 12),
        Center(
          child: Text(
            'بالــتوفــيق',
            style: TextStyle(
              fontSize: MediaQuery.of(context).size.height * 0.022,
              color: CupertinoColors.systemGreen,
              fontFamily: 'Kufi',
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        const SizedBox(height: 12), */
        /* SizedBox(
          width: double.infinity,
          child: CustomPaint(
            size: const Size(200, 3),
            painter: CurvePainter(),
          ),
        ) */
      ],
    );
  }

  Widget _buildRuleItem(BuildContext context, String text, Color color) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Text(
        text,
        textDirection: TextDirection.rtl,
        style: TextStyle(
          fontSize: 13,
          color: color,
          fontFamily: 'Kufi',
          fontWeight: FontWeight.bold,
          height: 1.4,
        ),
      ),
    );
  }
}
