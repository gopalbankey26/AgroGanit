class CropModel {
  final int? id;
  final String? fieldName;
  final String? cropName;
  final String? fieldSize;
  final String? fieldUnit;
  final String? cropType;
  final DateTime? sowingDate;
  final String? irrigationSource;
  final String? notes;

  CropModel({
    this.id,
    this.fieldName,
    this.cropName,
    this.fieldSize,
    this.fieldUnit,
    this.cropType,
    this.sowingDate,
    this.irrigationSource,
    this.notes,
  });

  factory CropModel.fromJson(Map<String, dynamic> json) {
    return CropModel(
      id: json['id'],
      fieldName: json['field_name'],
      cropName: json['crop_name'],
      fieldSize: json['field_size'],
      fieldUnit: json['field_unit'],
      cropType: json['crop_type'],
      sowingDate: json['sowing_date'] != null
          ? DateTime.tryParse(json['sowing_date'])
          : null,
      irrigationSource: json['irrigation_source'],
      notes: json['additional_notes'],
    );
  }
}
