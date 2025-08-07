class IncomeSourcesModel {
  String? source;
  dynamic? amount;
  String? productName;
  String? percent;

  IncomeSourcesModel({this.source, this.amount});

  IncomeSourcesModel.fromJson(Map<String, dynamic> json) {
    source = json['source'] ?? '';
    amount = json['amount'] ?? '';
    productName = json['product_name'] ?? '';
    percent = json['percent'] ?? '';
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['source'] = source;
    data['amount'] = amount;
    data['product_name'] = productName;
    data['percent'] = percent;
    return data;
  }
}
