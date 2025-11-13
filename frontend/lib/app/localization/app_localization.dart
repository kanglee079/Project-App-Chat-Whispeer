import 'package:get/get.dart';
import 'en_US.dart';
import 'vi_VN.dart';

class AppLocalization extends Translations {
  @override
  Map<String, Map<String, String>> get keys => {
        'vi_VN': ViVN.translations,
        'en_US': EnUS.translations,
      };
}

