class AdvisoryShopModel {
  int? id;
  String? name;
  String? location;
  String? hours;
  String? products;
  String? contactNumber;
  String? createdAt;

  AdvisoryShopModel(
      {this.id,
        this.name,
        this.location,
        this.hours,
        this.products,
        this.contactNumber,
        this.createdAt});

  AdvisoryShopModel.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    location = json['location'];
    hours = json['hours'];
    products = json['products'];
    contactNumber = json['contact_number'];
    createdAt = json['created_at'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['name'] = name;
    data['location'] = location;
    data['hours'] = hours;
    data['products'] = products;
    data['contact_number'] = contactNumber;
    data['created_at'] = createdAt;
    return data;
  }
}
