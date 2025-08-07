class WeatherModel {
  double? temperature;
  int? humidity;
  String? condition;
  double? wind;

  WeatherModel({this.temperature, this.humidity, this.condition, this.wind});

  WeatherModel.fromJson(Map<String, dynamic> json) {
    temperature = json['temperature'];
    humidity = json['humidity'];
    condition = json['condition'];
    wind = json['wind'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['temperature'] = temperature;
    data['humidity'] = humidity;
    data['condition'] = condition;
    data['wind'] = wind;
    return data;
  }
}
