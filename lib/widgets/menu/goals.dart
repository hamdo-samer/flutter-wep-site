import 'package:arvz_celik/constants.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class Goals extends StatelessWidget {
  const Goals({super.key});

  @override
  Widget build(BuildContext context) {
    // ناخذ حجم الشاشة لتكبير النص قليلا على الشاشات الكبيرة
    final screenWidth = MediaQuery.of(context).size.width;
    double goalFontSize = screenWidth < 600 ? 14.0 : 16.0;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(vertical: kDefaultPadding),
          child: Text(
            'Hizmetlerimiz',
            style: Theme.of(context).textTheme.titleSmall?.copyWith(
              fontSize: goalFontSize + 2,
              fontWeight: FontWeight.bold,
              color: kBodyTextColor,
            ),
          ),
        ),
        ..._goalTexts.map(
          (text) => buildGoalItem(text: text, fontSize: goalFontSize),
        ),
      ],
    );
  }

  // القائمة
  static const List<String> _goalTexts = [
    'Çelik Konstrüksiyon',
    'Makine mekanik',
    'Revizyon',
    'Boru imalat montaj inşaat',
    'Elektrik',
    'Tel çit satış uygulama',
    'Sondaj ve Zemin etüdü',
    'Havuz inşaat bakım',
    'Güneş enerji sistemleri',
    'Tarım',
    'Ulaşım Nakliye',
    'Temizlik',
  ];

  // عنصر الخدمة
  Padding buildGoalItem({required String text, required double fontSize}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: kDefaultPadding / 2),
      child: Row(
        children: [
          SvgPicture.asset(
            'assets/icons/check.svg',
            width: 18,
            height: 18,
            colorFilter: const ColorFilter.mode(kPrimaryColor, BlendMode.srcIn),
          ),
          const SizedBox(width: kDefaultPadding / 2),
          Expanded(
            child: Text(
              text,
              style: TextStyle(
                fontSize: fontSize,
                color: kBodyTextColor,
                fontWeight: FontWeight.w400,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
