import 'package:arvz_celik/constants.dart';
import 'package:arvz_celik/responsive.dart';
import 'package:flutter/material.dart';

class IconInfo extends StatelessWidget {
  const IconInfo({super.key});

  @override
  Widget build(BuildContext context) {
    final List<InfoItem> infoItems = [
      InfoItem(icon: Icons.supervisor_account, text: '1000+', label: 'Müşteri'),
      InfoItem(icon: Icons.location_on, text: '150+', label: 'Projeler'),
      InfoItem(icon: Icons.public, text: '30', label: 'Ülkeler'),
      InfoItem(icon: Icons.stars, text: '13K+', label: 'Yıldızlar'),
    ];

    final isMobile = Responsive.isMobileLarge(context);

    return Padding(
      padding: const EdgeInsets.all(kDefaultPadding * 3),
      child:
          isMobile
              ? Column(
                children: [
                  Row(
                    children:
                        infoItems
                            .take(2)
                            .map(
                              (item) =>
                                  Expanded(child: buildIconInfo(context, item)),
                            )
                            .toList(),
                  ),
                  SizedBox(height: kDefaultPadding * 2),
                  Row(
                    children:
                        infoItems
                            .skip(2)
                            .map(
                              (item) =>
                                  Expanded(child: buildIconInfo(context, item)),
                            )
                            .toList(),
                  ),
                ],
              )
              : Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children:
                    infoItems
                        .map((item) => buildIconInfo(context, item))
                        .toList(),
              ),
    );
  }

  Column buildIconInfo(BuildContext context, InfoItem item) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Container(
          padding: EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: const Color.fromARGB(255, 255, 255, 255).withValues(alpha: 25),
            shape: BoxShape.circle,
          ),
          child: Icon(item.icon, size: 50.0, color: kPrimaryColor),
        ),
        SizedBox(height: 10),
        Text(
          item.text,
          style: Theme.of(context).textTheme.headlineSmall!.copyWith(
            color: const Color.fromARGB(255, 255, 255, 255),
            fontSize: 28,
            fontWeight: FontWeight.bold,
          ),
        ),
        Text(
          item.label,
          style: Theme.of(
            context,
          ).textTheme.titleSmall!.copyWith(fontWeight: FontWeight.w500),
        ),
      ],
    );
  }
}

class InfoItem {
  // بدون "_"
  final IconData icon;
  final String text;
  final String label;

  const InfoItem({required this.icon, required this.text, required this.label});
}
