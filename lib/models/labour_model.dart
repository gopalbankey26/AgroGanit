class LabourModel {
  final int id;
  final String name;
  final String mobile;
  final String dailyWage;
  final String gender;
  final String? address;
  int? user;
  bool isPresent;
  String attendanceStatus; // <-- ADD THIS LINE

  LabourModel({
    required this.id,
    required this.name,
    required this.mobile,
    required this.dailyWage,
    required this.gender,
    this.address,
    this.isPresent = false,
    this.attendanceStatus = '',
    this.user,

  });

  factory LabourModel.fromJson(Map<String, dynamic> json) {
    return LabourModel(
      id: json['id'],
      name: json['name'],
      mobile: json['mobile'],
      dailyWage: json['daily_wage'],
      gender: json['gender'],
      address: json['address'],
      user : json['user'],
      isPresent: json['isPresent'] ?? false,
      attendanceStatus: json['attendanceStatus'] ?? '', // <-- INCLUDE THIS
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'mobile': mobile,
      'wage': dailyWage,
      'gender': gender,
      'address': address,
      'isPresent': isPresent,
      'attendanceStatus': attendanceStatus,
      'user':user// <-- INCLUDE THIS
    };
  }
}
