# ARVZ Çelik Yapı · Flutter Web

A responsive company portfolio built from Flutter widgets. The side panel presents contact details and company goals. The main area combines an introduction, project cards and recommendations.

## Run in Chrome

Use Flutter with Dart 3.7.2 or a compatible newer 3.x release.

    flutter pub get
    flutter run -d chrome

To build the web bundle, run `flutter build web`. Review the deployed page at desktop and phone widths. Check that project cards wrap and the contact links open the intended destinations.

## Read the code

| File | Role |
| --- | --- |
| [main.dart](lib/main.dart) | App entry point |
| [responsive.dart](lib/responsive.dart) | Layout rules |
| [Main section](lib/widgets/main/main_section.dart) | Page composition |
| [Menu](lib/widgets/menu/) | Navigation and company details |
| [Models](lib/models/) | Portfolio and recommendation content |

The entry point renders a presentation site. Keep service credentials out of client builds. Google Fonts may need network access.

## بالعربية

واجهة تعريفية لشركة إنشاءات مبنية باستخدام Flutter. يمكن تعديل بيانات المشاريع والتوصيات في مجلد النماذج، وتخصيص عناصر العرض من مجلد الواجهات. يوجد أيضًا [إصدار مستقل بتقنيات الويب](https://github.com/hamdo-samer/construction-company-website).
