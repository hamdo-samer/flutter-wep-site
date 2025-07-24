import 'package:arvz_celik/constants.dart';
import 'package:flutter/material.dart';

class ContactInfo extends StatelessWidget {
  const ContactInfo({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        buildContactInfo(title: 'Adres:', text: 'Merkez/Tunceli\nAtatürk Mh.'),
        buildContactInfo(
          title: 'Cadde:',
          text: 'Hatice Beyaztaş Cd.\nYıldız Apt. No 14/B',
        ),
        buildContactInfo(title: 'Ülke:', text: 'Türkiye'),
        buildContactInfo(title: 'Email:', text: 'arvzcelikyap1@gmail.com'),
        buildContactInfo(title: 'Telefon:', text: '+90 533 731 62 20'),
      ],
    );
  }

  Widget buildContactInfo({required String title, required String text}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: kDefaultPadding / 2),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            flex: 2,
            child: Text(
              title,
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            flex: 3,
            child: Text(
              text,
              style: TextStyle(color: kBodyTextColor, height: 1.4),
            ),
          ),
        ],
      ),
    );
  }
}
