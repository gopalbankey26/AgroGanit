class CropBuyerTransactionModel {
  String? date;
  String? label;
  List<Transactions>? transactions;

  CropBuyerTransactionModel({this.date, this.label, this.transactions});

  CropBuyerTransactionModel.fromJson(Map<String, dynamic> json) {
    date = json['date'];
    label = json['label'];
    if (json['transactions'] != null) {
      transactions = <Transactions>[];
      json['transactions'].forEach((v) {
        transactions!.add(Transactions.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['date'] = date;
    data['label'] = label;
    if (transactions != null) {
      data['transactions'] = transactions!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Transactions {
  String? type;
  String? title;
  String? subtitle;
  String? time;

  Transactions({this.type, this.title, this.subtitle, this.time});

  Transactions.fromJson(Map<String, dynamic> json) {
    type = json['type'];
    title = json['title'];
    subtitle = json['subtitle'];
    time = json['time'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['type'] = type;
    data['title'] = title;
    data['subtitle'] = subtitle;
    data['time'] = time;
    return data;
  }
}
