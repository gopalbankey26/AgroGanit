class LabourAttendanceModel {
  int? id;
  Labour? labour;
  String? date;
  String? status;

  LabourAttendanceModel({this.id, this.labour, this.date, this.status});

  LabourAttendanceModel.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    labour =
    json['labour'] != null ? new Labour.fromJson(json['labour']) : null;
    date = json['date'];
    status = json['status'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    if (this.labour != null) {
      data['labour'] = this.labour!.toJson();
    }
    data['date'] = this.date;
    data['status'] = this.status;
    return data;
  }
}

class Labour {
  int? id;
  String? name;
  String? mobile;
  String? dailyWage;
  String? gender;
  String? address;
  int? user;

  Labour(
      {this.id,
        this.name,
        this.mobile,
        this.dailyWage,
        this.gender,
        this.address,
        this.user});

  Labour.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    mobile = json['mobile'];
    dailyWage = json['daily_wage'];
    gender = json['gender'];
    address = json['address'];
    user = json['user'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['name'] = this.name;
    data['mobile'] = this.mobile;
    data['daily_wage'] = this.dailyWage;
    data['gender'] = this.gender;
    data['address'] = this.address;
    data['user'] = this.user;
    return data;
  }
}
