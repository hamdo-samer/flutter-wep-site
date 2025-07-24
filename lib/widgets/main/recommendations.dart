import 'package:arvz_celik/constants.dart';
import 'package:arvz_celik/models/recommendation.dart';
import 'package:arvz_celik/widgets/main/recommendation.dart';
import 'package:flutter/material.dart';

class Recommendations extends StatelessWidget {
  const Recommendations({super.key});

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isMobile = screenWidth < 600;
    final isTablet = screenWidth >= 600 && screenWidth < 1024;

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: kDefaultPadding),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'müşteri önerileri',
            style: Theme.of(context).textTheme.headlineSmall,
          ),
          const SizedBox(height: kDefaultPadding),
          if (isMobile)
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: List.generate(
                  demoRecommendations.length,
                  (index) => Container(
                    width: screenWidth * 0.8,
                    margin: const EdgeInsets.only(right: kDefaultPadding),
                    child: RecommendationCard(
                      recommendation: demoRecommendations[index],
                    ),
                  ),
                ),
              ),
            )
          else
            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: demoRecommendations.length,
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: isTablet ? 2 : 3, // لو تابلت 2، لو ديسكتوب 3
                mainAxisSpacing: kDefaultPadding,
                crossAxisSpacing: kDefaultPadding,
                childAspectRatio:
                    isTablet ? 4 / 3 : 3 / 2, // تناسب أفضل حسب الجهاز
              ),
              itemBuilder:
                  (context, index) => RecommendationCard(
                    recommendation: demoRecommendations[index],
                  ),
            ),
        ],
      ),
    );
  }
}
