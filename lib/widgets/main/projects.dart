import 'package:flutter/material.dart';
import 'package:arvz_celik/constants.dart';
import 'package:arvz_celik/models/projects.dart';
import 'package:arvz_celik/responsive.dart';
import 'package:arvz_celik/widgets/main/project_card.dart';

class Projects extends StatelessWidget {
  const Projects({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(kDefaultPadding),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Text(
            'Projelerimiz',
            style: Theme.of(
              context,
            ).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: kDefaultPadding * 2),

          Responsive(
            desktop: buildGridView(crossAxisCount: 3, childAspectRatio: 0.75),
            tablet: buildGridView(crossAxisCount: 2, childAspectRatio: 0.75),
            mobileLarge: buildGridView(
              crossAxisCount: MediaQuery.of(context).size.width < 600 ? 1 : 2,
              childAspectRatio: 0.8,
            ),
            mobile: buildGridView(crossAxisCount: 1, childAspectRatio: 0.9),
          ),
        ],
      ),
    );
  }

  GridView buildGridView({
    required int crossAxisCount,
    required double childAspectRatio,
  }) {
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: demoProjects.length,
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: crossAxisCount,
        childAspectRatio: childAspectRatio,
        crossAxisSpacing: kDefaultPadding,
        mainAxisSpacing: kDefaultPadding,
      ),
      itemBuilder:
          (context, index) => ProjectCard(project: demoProjects[index]),
    );
  }
}
