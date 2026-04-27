class Community {
  final int id;
  final String name;
  final String description;
  final int createdBy;
  final String creatorName;
  final int memberCount;
  final int maxMembers;
  final bool isPrivate;
  final DateTime createdAt;
  final String? userRole;
  final String? communityImageUrl;

  Community({
    required this.id,
    required this.name,
    required this.description,
    required this.createdBy,
    required this.creatorName,
    required this.memberCount,
    required this.maxMembers,
    required this.isPrivate,
    required this.createdAt,
    this.userRole,
    this.communityImageUrl,
  });

  factory Community.fromJson(Map<String, dynamic> json) {
    return Community(
      id: json['id'],
      name: json['name'] ?? '',
      description: json['description'] ?? '',
      createdBy: json['created_by'],
      creatorName: json['creator_name'] ?? '',
      memberCount: json['member_count'] ?? 0,
      maxMembers: json['max_members'] ?? 100,
      isPrivate: json['is_private'] ?? false,
      createdAt: DateTime.parse(json['created_at']),
      userRole: json['user_role'],
      communityImageUrl: json['community_image_url'],
    );
  }
}

class CommunityMember {
  final int userId;
  final String name;
  final String email;
  final String role;
  final DateTime joinedAt;
  final double accuracy;
  final int totalRecitations;
  final int currentStreak;
  final String? profileImageUrl;

  CommunityMember({
    required this.userId,
    required this.name,
    required this.email,
    required this.role,
    required this.joinedAt,
    required this.accuracy,
    required this.totalRecitations,
    required this.currentStreak,
    this.profileImageUrl,
  });

  factory CommunityMember.fromJson(Map<String, dynamic> json) {
    return CommunityMember(
      userId: json['user_id'],
      name: json['name'] ?? '',
      email: json['email'] ?? '',
      role: json['role'] ?? 'member',
      joinedAt: DateTime.parse(json['joined_at']),
      accuracy: (json['accuracy'] ?? 0).toDouble(),
      totalRecitations: json['total_recitations'] ?? 0,
      currentStreak: json['current_streak'] ?? 0,
      profileImageUrl: json['profile_image_url'],
    );
  }
}
