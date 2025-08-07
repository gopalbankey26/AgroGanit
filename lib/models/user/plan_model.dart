class PlanModel {
  final int? id;
  final String? name;
  final String? price;
  final String? duration;
  final String? features;
  final int? deviceLimit;

  PlanModel({
    this.id,
    this.name,
    this.price,
    this.duration,
    this.features,
    this.deviceLimit,
  });

  factory PlanModel.fromJson(Map<String, dynamic> json) {
    return PlanModel(
      id: json['id'],
      name: json['name'],
      price: json['price'],
      duration: json['duration'],
      features: json['features'],
      deviceLimit: json['device_limit'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "id": id,
      "name": name,
      "price": price,
      "duration": duration,
      "features": features,
      "device_limit": deviceLimit,
    };
  }
}
