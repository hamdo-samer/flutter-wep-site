import 'package:arvz_celik/constants.dart';
import 'package:arvz_celik/widgets/main/main_section.dart';

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

void main()  {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Arvz Çelik Yapı',
      theme: ThemeData.dark().copyWith(
        primaryColor: kPrimaryColor,
        scaffoldBackgroundColor: kBgColor,
        canvasColor: kBgColor,
        textTheme: GoogleFonts.poppinsTextTheme(Theme.of(context).textTheme)
            .apply(bodyColor: Colors.white)
            .copyWith(
              bodyLarge: const TextStyle(color: kBodyTextColor),
              bodyMedium: const TextStyle(color: kBodyTextColor),
            ),
      ),

      home: MainSection(
        
      ), // ⭐ تأكد من إضافة const هنا
    );
  }
}
