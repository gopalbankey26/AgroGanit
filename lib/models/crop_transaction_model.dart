class CropTransactionModel {
  bool? fallback;
  String? period;
  List<CropTransactionsDetails>? transactions;

  CropTransactionModel({this.fallback, this.period, this.transactions});

  CropTransactionModel.fromJson(Map<String, dynamic> json) {
    fallback = json['fallback'];
    period = json['period'];
    if (json['transactions'] != null) {
      transactions = <CropTransactionsDetails>[];
      json['transactions'].forEach((v) {
        transactions!.add(CropTransactionsDetails.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['fallback'] = fallback;
    data['period'] = period;
    if (transactions != null) {
      data['transactions'] = transactions!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class CropTransactionsDetails {
  String? cropName;
  String? bags;
  String? rate;
  String? dateTime;
  String? amount;
  String? paymentStatus;

  CropTransactionsDetails(
      {this.cropName,
        this.bags,
        this.rate,
        this.dateTime,
        this.amount,
        this.paymentStatus});

  CropTransactionsDetails.fromJson(Map<String, dynamic> json) {
    cropName = json['crop_name'];
    bags = json['bags'];
    rate = json['rate'];
    dateTime = json['date_time'];
    amount = json['amount'];
    paymentStatus = json['payment_status'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['crop_name'] = cropName;
    data['bags'] = bags;
    data['rate'] = rate;
    data['date_time'] = dateTime;
    data['amount'] = amount;
    data['payment_status'] = paymentStatus;
    return data;
  }
}
