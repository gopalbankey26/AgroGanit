class AdvisoryCountModel {
  String? title;
  int? count;

  AdvisoryCountModel({this.title, this.count});

  AdvisoryCountModel.fromJson(Map<String, dynamic> json) {
    title = json['title'];
    count = json['count'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['title'] = this.title;
    data['count'] = this.count;
    return data;
  }
}
