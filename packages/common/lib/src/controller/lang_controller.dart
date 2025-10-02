import 'dart:ui';

import 'package:common/common.dart';
import 'package:get/get.dart';

class LanguageController extends GetxController {
  final language = 0.obs;

  @override
  void onInit() {
    _initLanguageSetting();
    super.onInit();
  }

  void _initLanguageSetting() {
    language.value = DataSp.getLanguage();
  }

  void switchLanguage(index) async {
    await DataSp.putLanguage(index);
    language.value = index;
    updateLanguage();
  }

  static bool isCN() => DataSp.getLanguage() == 1;

  static void updateLanguage() {
    Get.updateLocale(currentLocale);
  }

  static Locale get currentLocale {
    final index = DataSp.getLanguage();
    return switch (index) {
      1 => const Locale('zh', 'CN'), //简体中文
      2 => const Locale('en', 'US'), //英语
      3 => const Locale('id', 'ID'), //印尼语
      4 => const Locale('ja', 'JP'), //日语
      5 => const Locale('ko', 'KR'), //韩语
      6 => const Locale('ms', 'MY'), //马来语
      7 => const Locale('th', 'TH'), //泰语
      8 => const Locale('vi', 'VN'), //越南语
      9 => const Locale('zh', 'HK'), //繁体中文
      _ => getLocale() //系统
    };
  }

  /// 需要 fallback
  static Locale getLocale({Locale? root}) {
    final code = root ?? PlatformDispatcher.instance.locale;
    var locale = code;
    if (locale.scriptCode != null) {
      locale = Locale(code.languageCode, code.countryCode);
      if (code.languageCode == 'zh') {
        if (code.scriptCode == 'Hant') {
          locale = LocaleType.zhHk.locale!;
        } else if (code.scriptCode == 'Hans') {
          locale = LocaleType.zhCn.locale!;
        }
      }
    }

    return locale;
  }

  static String getLangCode() {
    final current = currentLocale;

    if (LocaleType.values.any((e) => e.locale == current)) {
      return current.toLanguageTag();
    }
    // fallback
    return 'en-US';
  }
}

enum LocaleType {
  system(null),
  zhCn(Locale('zh', 'CN')),
  enUs(Locale('en', 'US')),
  idId(Locale('id', 'ID')),
  jaJp(Locale('ja', 'JP')),
  koKr(Locale('ko', 'KR')),
  msMy(Locale('ms', 'MY')),
  thTh(Locale('th', 'TH')),
  viVn(Locale('vi', 'VN')),
  zhHk(Locale('zh', 'HK')),
  ;

  const LocaleType(this.locale);
  final Locale? locale;

  static LocaleType fromIndex(int index) {
    if (index >= values.length) return system;
    return values[index];
  }
}
