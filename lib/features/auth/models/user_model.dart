class UserModel {
  final int id;
  final String email;
  final String? provider;
  final String? subscriptionStatus;
  final bool isEmailVerified;
  final String? firstName;
  final String? lastName;
  final String? profileImageUrl;
  final String? subscriptionPlan;
  final DateTime? subscriptionEndDate;

  UserModel({
    required this.id,
    required this.email,
    this.provider,
    this.subscriptionStatus,
    required this.isEmailVerified,
    this.firstName,
    this.lastName,
    this.profileImageUrl,
    this.subscriptionPlan,
    this.subscriptionEndDate,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['id'],
      email: json['email'],
      provider: json['provider'],
      subscriptionStatus: json['subscription_status'],
      isEmailVerified: json['is_email_verified'] ?? false,
      firstName: json['first_name'],
      lastName: json['last_name'],
      profileImageUrl: json['profile_image_url'] != null 
          ? "\${json['profile_image_url']}?v=\${DateTime.now().millisecondsSinceEpoch}"
          : null,
      subscriptionPlan: json['subscription_plan'],
      subscriptionEndDate: json['subscription_end_date'] != null
          ? DateTime.parse(json['subscription_end_date'])
          : null,
    );
  }

  String get displayName {
    if (firstName != null && lastName != null) {
      return '$firstName $lastName';
    }
    return firstName ?? lastName ?? email.split('@')[0];
  }
}
