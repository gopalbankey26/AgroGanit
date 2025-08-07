class AdvisoryContactsModel {
  int? id;
  String? name;
  String? designation;
  String? district;
  String? specialization;
  String? phone;
  String? email;
  String? officeAddress;
  String? timing;

  AdvisoryContactsModel(
      {this.id,
        this.name,
        this.designation,
        this.district,
        this.specialization,
        this.phone,
        this.email,
        this.officeAddress,
        this.timing});

  AdvisoryContactsModel.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    designation = json['designation'];
    district = json['district'];
    specialization = json['specialization'];
    phone = json['phone'];
    email = json['email'];
    officeAddress = json['office_address'];
    timing = json['timing'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = id;
    data['name'] = name;
    data['designation'] = designation;
    data['district'] = district;
    data['specialization'] = specialization;
    data['phone'] = phone;
    data['email'] = email;
    data['office_address'] = officeAddress;
    data['timing'] = timing;
    return data;
  }
}
