class UserData {
  final int id;
  final String? userName;
  final String? userPhone;
  final String? userEmail;
  final String? userAddress;
  final String? userLatitude;
  final String? userLongitude;
  final List<String>? userImages;
  final String? userSocialType;
  final bool? userIsProfileComplete;
  final bool? userIsForgot;
  final String? userPackageName;
  final String? userPackageExpire;
  final String? userProfileType;
  final List<String>? userClubType;
  final bool? userAdminBlock;
  final String? deletedAt;
  final String? scheduledForDeletion;
  final DateTime? createdAt;  // 👈 String se change kiya
  final DateTime? updatedAt;  // 👈 String se change kiya
  final String? stripeAccountId;
  final String? authorization;

  UserData({
    required this.id,
     this.userName,
     this.userPhone,
     this.userEmail,
     this.userAddress,
     this.userLatitude,
     this.userLongitude,
     this.userImages,
     this.userSocialType,
     this.userIsProfileComplete,
     this.userIsForgot,
     this.userPackageName,
    this.userPackageExpire,
     this.userProfileType,
     this.userClubType,
     this.userAdminBlock,
    this.deletedAt,
    this.scheduledForDeletion,
    this.createdAt,
    this.updatedAt,
    this.stripeAccountId,
     this.authorization,
  });

  factory UserData.fromJson(Map<String, dynamic> json) {
    return UserData(
      id: json['id'] ?? 0,
      userName: json['user_name'] ?? '',
      userPhone: json['user_phone'] ?? '',
      userEmail: json['user_email'] ?? '',
      userAddress: json['user_address'] ?? '',
      userLatitude: json['user_latitude'] ?? '',
      userLongitude: json['user_longitude'] ?? '',
      userImages:(json['user_image'] as List<dynamic>? ?? [])
          .whereType<String>()
          .toList(),
      //userImages: List<String>.from(json['user_image'] ?? []),
      userSocialType: json['user_social_type'] ?? '',
      userIsProfileComplete: json['user_is_profile_complete'] ?? false,
      userIsForgot: json['user_is_forgot'] ?? false,
      userPackageName: json['user_package_name'] ?? '',
      userPackageExpire: json['user_package_expire'],
      userProfileType: json['user_profile_type'] ?? '',
      userClubType: List<String>.from(json['user_club_type'] ?? []),
      userAdminBlock: json['user_admin_block'] ?? false,
      deletedAt: json['deleted_at'],
      scheduledForDeletion: json['scheduled_for_deletion'],
      createdAt: DateTime.tryParse(json['created_at'] ?? ''), // 👈 safe parsing
      updatedAt: DateTime.tryParse(json['updated_at'] ?? ''), // 👈 safe parsing
      stripeAccountId: json['stripe_account_id'],
      authorization: json['authorization'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'user_name': userName,
      'user_phone': userPhone,
      'user_email': userEmail,
      'user_address': userAddress,
      'user_latitude': userLatitude,
      'user_longitude': userLongitude,
      'user_image': userImages,
      'user_social_type': userSocialType,
      'user_is_profile_complete': userIsProfileComplete,
      'user_is_forgot': userIsForgot,
      'user_package_name': userPackageName,
      'user_package_expire': userPackageExpire,
      'user_profile_type': userProfileType,
      'user_club_type': userClubType,
      'user_admin_block': userAdminBlock,
      'deleted_at': deletedAt,
      'scheduled_for_deletion': scheduledForDeletion,
      'created_at': createdAt?.toIso8601String(), // 👈 serialize back to String
      'updated_at': updatedAt?.toIso8601String(),
      'stripe_account_id': stripeAccountId,
      'authorization': authorization,
    };
  }

  /// 🔹 Empty constructor
  factory UserData.empty() {
    return UserData(
      id: 0,
      userName: '',
      userPhone: '',
      userEmail: '',
      userAddress: '',
      userLatitude: '',
      userLongitude: '',
      userImages: [],
      userSocialType: '',
      userIsProfileComplete: false,
      userIsForgot: false,
      userPackageName: '',
      userPackageExpire: null,
      userProfileType: '',
      userClubType: [],
      userAdminBlock: false,
      deletedAt: null,
      scheduledForDeletion: null,
      createdAt: null,
      updatedAt: null,
      stripeAccountId: null,
      authorization: '',
    );
  }
}
