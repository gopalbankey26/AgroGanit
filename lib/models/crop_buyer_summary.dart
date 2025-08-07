class CropBuyerSummaryModel {
  dynamic? totalSaleValue;
  dynamic? totalReceived;
  dynamic? totalDue;
  String? lastSaleDate;

  CropBuyerSummaryModel(
      {this.totalSaleValue,
        this.totalReceived,
        this.totalDue,
        this.lastSaleDate});

  CropBuyerSummaryModel.fromJson(Map<String, dynamic> json) {
    totalSaleValue = json['total_sale_value'];
    totalReceived = json['total_received'];
    totalDue = json['total_due'];
    lastSaleDate = json['last_sale_date'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['total_sale_value'] = totalSaleValue;
    data['total_received'] = totalReceived;
    data['total_due'] = totalDue;
    data['last_sale_date'] = lastSaleDate;
    return data;
  }
}
