class ReportsExpenseCategoryModel {
  String? category;
  dynamic? amount;
  dynamic? percent;

  ReportsExpenseCategoryModel({this.category, this.amount, this.percent});

  ReportsExpenseCategoryModel.fromJson(Map<String, dynamic> json) {
    category = json['category'];
    amount = json['amount'];
    percent = json['percent'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['category'] = this.category;
    data['amount'] = this.amount;
    data['percent'] = this.percent;
    return data;
  }
}
