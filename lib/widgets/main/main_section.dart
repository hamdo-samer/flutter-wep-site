import 'package:arvz_celik/screens/home_screen.dart';
import 'package:arvz_celik/widgets/main/home_banner.dart';
import 'package:arvz_celik/widgets/main/icon_info.dart';
import 'package:arvz_celik/widgets/main/projects.dart';
import 'package:arvz_celik/widgets/main/recommendations.dart';
import 'package:flutter/material.dart';

class MainSection extends StatelessWidget {
  const MainSection({super.key});

  @override
  Widget build(BuildContext context) {
    return HomeScreen(
mainSection: SingleChildScrollView(
  child: Column(
    children: [
      HomeBanner( ),
      IconInfo(),
     Projects(),
     Recommendations(),
    ],
  ),
),

    );
  }
}


