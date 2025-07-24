import 'package:arvz_celik/constants.dart';
import 'package:arvz_celik/responsive.dart';
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class HomeBanner extends StatelessWidget {
  const HomeBanner({super.key});

  @override
  Widget build(BuildContext context) {
    final bool isMobile = Responsive.isMobile(context);
    final bool isDesktop = Responsive.isDesktop(context);

    return AspectRatio(
      aspectRatio: isMobile ? 1 : 1.7,
      child: Stack(
        fit: StackFit.expand,
        children: [
          // صورة الخلفية
          Image.asset('assets/images/project-01.jpeg', fit: BoxFit.cover),

          // لون تغطية شفاف فوق الصورة
          Container(color: Color.fromARGB(100, 0, 0, 0)),

          // النص والزر
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: kDefaultPadding),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (!isMobile) const Spacer(flex: 2),

                Text(
                  'Hepimiz için güzel bir gelecek\ninşa edelim!',
                  style:
                      isDesktop
                          ? Theme.of(context).textTheme.displayMedium!.copyWith(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          )
                          : Theme.of(context).textTheme.displaySmall!.copyWith(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                ),

                const SizedBox(height: kDefaultPadding),

                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: kPrimaryColor,
                    padding: EdgeInsets.symmetric(
                      horizontal: kDefaultPadding * 2,
                      vertical: kDefaultPadding,
                    ),
                  ),
                  onPressed: () async {
                    final Uri phoneUri = Uri(
                      scheme: 'tel',
                      path: '+905337316220',
                    );
                    if (!await launchUrl(
                      phoneUri,
                      mode: LaunchMode.externalApplication,
                    )) {
                      if (context.mounted) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text('Arama yapılamadı!')),
                        );
                      }
                    }
                  },

                  child: Text(
                    'Hemen arayın',
                    style: TextStyle(color: kDarkColor),
                  ),
                ),

                if (!isMobile) const Spacer(flex: 3),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
