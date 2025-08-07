class ShopModel {
  int? id;
  String? name;
  String? shopType;
  String? mobileNumber;
  String? address;
  String? notes;
  String? createdAt;
  int? user;

  ShopModel(
      {this.id,
        this.name,
        this.shopType,
        this.mobileNumber,
        this.address,
        this.notes,
        this.createdAt,
        this.user});

  ShopModel.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    shopType = json['shop_type'];
    mobileNumber = json['mobile_number'];
    address = json['address'];
    notes = json['notes'];
    createdAt = json['created_at'];
    user = json['user'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['name'] = this.name;
    data['shop_type'] = this.shopType;
    data['mobile_number'] = this.mobileNumber;
    data['address'] = this.address;
    data['notes'] = this.notes;
    data['created_at'] = this.createdAt;
    data['user'] = this.user;
    return data;
  }
}
