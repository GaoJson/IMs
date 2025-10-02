import 'dart:ffi';

class userFund {
  double? availableFund;
  bool? isPasswordSet;

  userFund({
    this.availableFund,
    this.isPasswordSet,
  });

  userFund.fromJson(Map<String, dynamic> json) {
    availableFund = double.tryParse(json['available_fund']!) ?? 0.00;
    isPasswordSet = json['is_password_set'];
  }

  Map<String, dynamic> toJson() {
    final data = <String, dynamic>{};
    data['available_fund'] = this.availableFund?.toStringAsFixed(2);
    data['is_password_set'] = this.isPasswordSet;
    return data;
  }
}
