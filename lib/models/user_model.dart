enum SignupType { google, manual }

class UserModel {
  final SignupType signupType;
  final String fullName;
  final String? email; // Google only
  final String? profilePhotoUrl; // Google only
  final String? username; // Manual only
  final DateTime? dateOfBirth; // Manual only
  final String? gender; // Manual only
  final String? instagramUsername; // Manual only
  final String? youtubeChannelUsername; // Manual only

  UserModel({
    required this.signupType,
    required this.fullName,
    this.email,
    this.profilePhotoUrl,
    this.username,
    this.dateOfBirth,
    this.gender,
    this.instagramUsername,
    this.youtubeChannelUsername,
  });
}
