import 'package:get/get.dart';
import 'package:intl/intl.dart' as intl;
import 'package:json_annotation/json_annotation.dart';

extension DateFormatExt on DateTime {
  String get ymd {
    return _format("yyyy-MM-dd", this);
  }
  String get ymdSlash {
    return _format("yyyy/MM/dd", this);
  }

  String get ym {
    return _format("yyyy-MM", this);
  }

  String get ymdot {
    return _format("yyyy.MM", this);
  }

  String get ymdhms {
    return _format("yyyy/MM/dd HH:mm:ss", this);
  }

  String get ymdhm {
    return _format("yyyy/MM/dd HH:mm", this);
  }

  String get ymdhmHyphen {
    return _format("yyyy-MM-dd HH:mm", this);
  }

  String get ymdhmsHyphen {
    return _format("yyyy-MM-dd HH:mm:ss", this);
  }
  String get hm {
    return _format("HH:mm", this);
  }

  String get monthd {
    return _format("MM/dd", this);
  }

  String get week {
    return _format("EEE", this);
  }
}

String _format(String? pattern, DateTime date) {
  try {
    final format = intl.DateFormat(pattern, Get.locale?.toString());
    return format.format(date);
  } catch (_) {}
  final format = intl.DateFormat(pattern);
  return format.format(date);
}

/// 数字格式化工具类
class NumberFormat {
  /// 格式化数字为指定小数位数的字符串(不进行四舍五入)
  /// [value] 要格式化的数值
  /// [places] 保留的小数位数,默认4位
  static String formatDecimal(dynamic value, {int places = 4}) {
    if (value == null) return '0.' + '0' * places;

    // 将输入转换为字符串
    String valueStr = value.toString();

    // 查找小数点位置
    int decimalIndex = valueStr.indexOf('.');

    if (decimalIndex != -1) {
      // 有小数点的情况
      if (valueStr.length < decimalIndex + places + 1) {
        // 小数位不足,补0
        return valueStr.padRight(decimalIndex + places + 1, '0');
      } else if (valueStr.length > decimalIndex + places + 1) {
        // 小数位过多,截取(不四舍五入)
        return valueStr.substring(0, decimalIndex + places + 1);
      }
      return valueStr;
    } else {
      // 没有小数点的情况,添加小数点和指定数量的0
      return valueStr + '.' + '0' * places;
    }
  }
}

final _d = intl.NumberFormat.decimalPatternDigits(decimalDigits: 0);
final _dPrice = intl.NumberFormat('#,##0.##');

extension DoubleExt on double {
  String get perZero {
    return _d.format(this * 100);
  }
}

extension PriceExt on double? {
  String get price {
    if (this case var price?) {
      return _dPrice.format(price);
    }
    return '';
  }
}

DateTime? parseTime(String time) {
  final date = DateTime.tryParse(time);
  if (date == null) return null;
  return date.toLocal();
}

const dateTimeKey = JsonKey(toJson: toDateJson, fromJson: fromDateJson);

DateTime? fromDateJson(dynamic date) {
  if (date is String) {
    return parseTime(date);
  } else if (date is int) {
    return DateTime.fromMillisecondsSinceEpoch(date);
  }

  return null;
}

int? toDateJson(DateTime? date) {
  return date?.millisecondsSinceEpoch;
}
