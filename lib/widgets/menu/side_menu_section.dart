import 'package:arvz_celik/constants.dart';
import 'package:arvz_celik/widgets/menu/contact_info.dart';
import 'package:arvz_celik/widgets/menu/goals.dart';
import 'package:arvz_celik/widgets/menu/logo.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:universal_html/html.dart' as html; // <-- مهم للتحميل في الويب

class SideMenuSection extends StatelessWidget {
  const SideMenuSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: SafeArea(
        child: Column(
          children: [
            const Logo(),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(kDefaultPadding),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const ContactInfo(),
                    const Divider(),
                    const Goals(),
                    const Divider(),
                    const SizedBox(height: kDefaultPadding),

                    // زر تحميل الكارت
                    TextButton(
                      onPressed: () {
                        final url = '/downloads/business_card.jpeg';
                        html.AnchorElement(href: url)
                          ..setAttribute('download', 'business_card.jpeg')
                          ..click();
                      },
                      child: FittedBox(
                        child: Row(
                          children: [
                            SvgPicture.asset('assets/icons/download.svg'),
                            const SizedBox(width: 8),
                            Text(
                              'Kartımızı indir',
                              style: Theme.of(context).textTheme.bodyLarge,
                            ),
                          ],
                        ),
                      ),
                    ),

                    // أيقونات التواصل الاجتماعي
                    Container(
                      margin: const EdgeInsets.only(top: kDefaultPadding * 2),
                      color: kSecondaryColor,
                      child: Row(
                        children: [
                          const Spacer(),
                          IconButton(
                            onPressed: () {},
                            icon: SvgPicture.asset(
                              'assets/icons/instagram.svg',
                            ),
                          ),
                          IconButton(
                            onPressed: () {},
                            icon: SvgPicture.asset('assets/icons/tiktok.svg'),
                          ),
                          IconButton(
                            onPressed: () {},
                            icon: SvgPicture.asset('assets/icons/whatsapp.svg'),
                          ),
                          const Spacer(),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
