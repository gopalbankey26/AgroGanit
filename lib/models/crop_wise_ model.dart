class CropWiseModel {
  String? cropName;
  String? fieldName;
  String? fieldSize;
  String? cropType;
  int? investment;
  int? revenue;
  int? profit;
  int? roi;

  CropWiseModel(
      {this.cropName,
        this.fieldName,
        this.fieldSize,
        this.cropType,
        this.investment,
        this.revenue,
        this.profit,
        this.roi});

  CropWiseModel.fromJson(Map<String, dynamic> json) {
    cropName = json['crop_name'];
    fieldName = json['field_name'];
    fieldSize = json['field_size'];
    cropType = json['crop_type'];
    investment = json['investment'];
    revenue = json['revenue'];
    profit = json['profit'];
    roi = json['roi'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['crop_name'] = cropName;
    data['field_name'] = fieldName;
    data['field_size'] = fieldSize;
    data['crop_type'] = cropType;
    data['investment'] = investment;
    data['revenue'] = revenue;
    data['profit'] = profit;
    data['roi'] = roi;
    return data;
  }
}
