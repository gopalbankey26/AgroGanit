class UserProfile {
  final String? fullName;
  final String? email;
  final String? mobile;
  final String? plan;
  final String? location;
  final String? language;
  final String? timezone;
  final bool? pushNotification;
  final bool? advisoryAlert;
  final bool? autoBackup;
  final bool? shareOnWhatsapp;

  UserProfile({
    this.fullName,
    this.email,
    this.mobile,
    this.plan,
    this.location,
    this.language,
    this.timezone,
    this.pushNotification,
    this.advisoryAlert,
    this.autoBackup,
    this.shareOnWhatsapp,
  });

  factory UserProfile.fromJson(Map<String, dynamic> json) {
    return UserProfile(
      fullName: json['full_name'],
      email: json['email'],
      mobile: json['mobile'],
      plan: json['plan'],
      location: json['location'],
      language: json['language'],
      timezone: json['timezone'],
      pushNotification: json['push_notification'],
      advisoryAlert: json['advisory_alert'],
      autoBackup: json['auto_backup'],
      shareOnWhatsapp: json['share_on_whatsapp'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "full_name": fullName,
      "email": email,
      "mobile": mobile,
      "plan": plan,
      "location": location,
      "language": language,
      "timezone": timezone,
      "push_notification": pushNotification,
      "advisory_alert": advisoryAlert,
      "auto_backup": autoBackup,
      "share_on_whatsapp": shareOnWhatsapp,
    };
  }
}
