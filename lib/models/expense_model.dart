class   ExpenseModel {
  String? shop;
  dynamic? totalAmount;
  dynamic? totalPaid;
  dynamic? totalDue;
  String? lastTransaction;
  List<Bills>? bills;

  ExpenseModel(
      {this.shop,
        this.totalAmount,
        this.totalPaid,
        this.totalDue,
        this.lastTransaction,
        this.bills});

  ExpenseModel.fromJson(Map<String, dynamic> json) {
    shop = json['shop'];
    totalAmount = json['total_amount'];
    totalPaid = json['total_paid'];
    totalDue = json['total_due'];
    lastTransaction = json['last_transaction'];
    if (json['bills'] != null) {
      bills = <Bills>[];
      json['bills'].forEach((v) {
        bills!.add(Bills.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['shop'] = shop;
    data['total_amount'] = totalAmount;
    data['total_paid'] = totalPaid;
    data['total_due'] = totalDue;
    data['last_transaction'] = lastTransaction;
    if (bills != null) {
      data['bills'] = bills!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Bills {
  String? billNo;
  String? date;
  String? shop;
  String? crop;
  String? expenseType;
  dynamic? totalAmount;
  dynamic? paidAmount;
  dynamic? dueAmount;
  String? status;

  Bills(
      {this.billNo,
        this.date,
        this.shop,
        this.crop,
        this.expenseType,
        this.totalAmount,
        this.paidAmount,
        this.dueAmount,
        this.status});

  Bills.fromJson(Map<String, dynamic> json) {
    billNo = json['bill_no'];
    date = json['date'];
    shop = json['shop'];
    crop = json['crop'];
    expenseType = json['expense_type'];
    totalAmount = json['total_amount'];
    paidAmount = json['paid_amount'];
    dueAmount = json['due_amount'];
    status = json['status'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['bill_no'] = billNo;
    data['date'] = date;
    data['shop'] = shop;
    data['crop'] = crop;
    data['expense_type'] = expenseType;
    data['total_amount'] = totalAmount;
    data['paid_amount'] = paidAmount;
    data['due_amount'] = dueAmount;
    data['status'] = status;
    return data;
  }
}
