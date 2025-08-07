class LoginResponse {
  final String refresh;
  final String access;
  final int userId;
  final String fullName;
  final String plan;

  LoginResponse({
    required this.refresh,
    required this.access,
    required this.userId,
    required this.fullName,
    required this.plan,
  });

  factory LoginResponse.fromJson(Map<String, dynamic> json) {

    print(json);
    return LoginResponse(
      refresh: json['refresh'],
      access: json['access'],
      userId: json['user_id'],
      fullName: json['full_name'],
      plan: json['plan'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'refresh': refresh,
      'access': access,
      'user_id': userId,
      'full_name': fullName,
      'plan': plan,
    };
  }
}
