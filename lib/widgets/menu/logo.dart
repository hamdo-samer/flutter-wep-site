import 'package:arvz_celik/constants.dart';
import 'package:flutter/material.dart';

class Logo extends StatelessWidget {
  const Logo({super.key});

  @override
  Widget build(BuildContext context) {
    // نأخذ عرض الشاشة
    final screenWidth = MediaQuery.of(context).size.width;

    // نحدد حجم الصورة والنصوص بناءً على عرض الشاشة
    double imageWidth = screenWidth < 600 ? 80.0 : 120.0;
    double titleFontSize = screenWidth < 600 ? 18.0 : 24.0;
    double subtitleFontSize = screenWidth < 600 ? 12.0 : 16.0;

    return AspectRatio(
      aspectRatio: 1.23,
      child: Container(
        color: kSecondaryColor,
        padding: const EdgeInsets.symmetric(horizontal: 16.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Spacer(flex: 2),
            Image.asset('assets/images/logo-01.png', width: imageWidth),
            Spacer(flex: 2),
            Text(
              'Arvz Çelik Yapı\nİnşaat Şirketi',
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                fontSize: titleFontSize,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 8.0),
            Text(
              'Deneyimli ekibimiz ile her türlü hizmetleri vermekteyiz.',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: subtitleFontSize,
                fontWeight: FontWeight.w200,
                height: 1.5,
                color: Colors.white70,
              ),
            ),
            Spacer(flex: 2),
          ],
        ),
      ),
    );
  }
}
