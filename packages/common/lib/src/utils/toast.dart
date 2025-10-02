import 'package:fluttertoast/fluttertoast.dart';

void toast(String? text) {
  if (text == null || text.trim().isEmpty) return;
  Fluttertoast.showToast(msg: text);
}
