class LeaderboardData {
  final List<LeaderboardEntry> top3;
  final List<LeaderboardEntry> rankings;
  final CurrentUserRank currentUser;
  final int totalParticipants;
  final int minRecitationsRequired;
  final String scoring;

  LeaderboardData({
    required this.top3,
    required this.rankings,
    required this.currentUser,
    required this.totalParticipants,
    required this.minRecitationsRequired,
    required this.scoring,
  });

  factory LeaderboardData.fromJson(Map<String, dynamic> json) {
    return LeaderboardData(
      top3: (json['top_3'] as List?)?.map((e) => LeaderboardEntry.fromJson(e)).toList() ?? [],
      rankings: (json['rankings'] as List?)?.map((e) => LeaderboardEntry.fromJson(e)).toList() ?? [],
      currentUser: CurrentUserRank.fromJson(json['current_user'] ?? {}),
      totalParticipants: json['total_participants'] ?? 0,
      minRecitationsRequired: json['min_recitations_required'] ?? 5,
      scoring: json['scoring'] ?? "",
    );
  }
}

class LeaderboardEntry {
  final int? rank;
  final String name;
  final String? profileImageUrl;
  final double accuracy;
  final int recitations;

  LeaderboardEntry({
    this.rank,
    required this.name,
    this.profileImageUrl,
    required this.accuracy,
    required this.recitations,
  });

  factory LeaderboardEntry.fromJson(Map<String, dynamic> json) {
    return LeaderboardEntry(
      rank: json['rank'],
      name: json['name'] ?? "",
      profileImageUrl: json['profile_image_url'],
      accuracy: (json['accuracy'] ?? 0).toDouble(),
      recitations: json['recitations'] ?? 0,
    );
  }
}

class CurrentUserRank {
  final int? rank;
  final String? message;

  CurrentUserRank({this.rank, this.message});

  factory CurrentUserRank.fromJson(Map<String, dynamic> json) {
    return CurrentUserRank(
      rank: json['rank'],
      message: json['message'],
    );
  }
}
