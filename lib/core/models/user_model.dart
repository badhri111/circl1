class UserModel {
  final String userId;
  final String username;
  final String email;
  final UserProfile profile;
  final UserStats stats;
  final List<String> joinedCommunities;
  final DateTime createdAt;

  UserModel({
    required this.userId,
    required this.username,
    required this.email,
    required this.profile,
    required this.stats,
    required this.joinedCommunities,
    required this.createdAt,
  });
}

class UserProfile {
  final String displayName;
  final String? profilePicture;
  final String? bio;
  final Dimensions dimensions;

  UserProfile({
    required this.displayName,
    this.profilePicture,
    this.bio,
    required this.dimensions,
  });
}

class Dimensions {
  final List<String> identity;
  final List<String> profession;
  final List<String> interests;
  final List<String> goals;

  Dimensions({
    required this.identity,
    required this.profession,
    required this.interests,
    required this.goals,
  });
}

class UserStats {
  final int reputationScore;
  final int postsCount;
  final int meetupsAttended;

  UserStats({
    required this.reputationScore,
    required this.postsCount,
    required this.meetupsAttended,
  });
}
