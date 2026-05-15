/// 📊 Government Scheme Model
class GovernmentScheme {
  final String id;
  final String name;
  final String description;
  final String category; // Education, Health, Jobs, etc.
  final String? imageUrl;
  final String eligibility;
  final List<String> requiredDocuments;
  final List<String> applicationSteps;
  final String? officialWebsiteUrl;
  final DateTime? deadline;
  final String? state; // For state-specific schemes
  final String ministry;
  final double? benefitAmount;
  final int? totalBeneficiaries;
  final DateTime createdAt;
  final DateTime? updatedAt;
  final bool isActive;

  GovernmentScheme({
    required this.id,
    required this.name,
    required this.description,
    required this.category,
    this.imageUrl,
    required this.eligibility,
    required this.requiredDocuments,
    required this.applicationSteps,
    this.officialWebsiteUrl,
    this.deadline,
    this.state,
    required this.ministry,
    this.benefitAmount,
    this.totalBeneficiaries,
    required this.createdAt,
    this.updatedAt,
    this.isActive = true,
  });

  /// Convert to JSON
  Map<String, dynamic> toJson() => {
    'id': id,
    'name': name,
    'description': description,
    'category': category,
    'imageUrl': imageUrl,
    'eligibility': eligibility,
    'requiredDocuments': requiredDocuments,
    'applicationSteps': applicationSteps,
    'officialWebsiteUrl': officialWebsiteUrl,
    'deadline': deadline?.toIso8601String(),
    'state': state,
    'ministry': ministry,
    'benefitAmount': benefitAmount,
    'totalBeneficiaries': totalBeneficiaries,
    'createdAt': createdAt.toIso8601String(),
    'updatedAt': updatedAt?.toIso8601String(),
    'isActive': isActive,
  };

  /// Convert from JSON
  factory GovernmentScheme.fromJson(Map<String, dynamic> json) {
    return GovernmentScheme(
      id: json['id'] as String,
      name: json['name'] as String,
      description: json['description'] as String,
      category: json['category'] as String,
      imageUrl: json['imageUrl'] as String?,
      eligibility: json['eligibility'] as String,
      requiredDocuments: List<String>.from(json['requiredDocuments'] as List? ?? []),
      applicationSteps: List<String>.from(json['applicationSteps'] as List? ?? []),
      officialWebsiteUrl: json['officialWebsiteUrl'] as String?,
      deadline: json['deadline'] != null ? DateTime.parse(json['deadline']) : null,
      state: json['state'] as String?,
      ministry: json['ministry'] as String,
      benefitAmount: (json['benefitAmount'] as num?)?.toDouble(),
      totalBeneficiaries: json['totalBeneficiaries'] as int?,
      createdAt: DateTime.parse(json['createdAt'] as String),
      updatedAt: json['updatedAt'] != null ? DateTime.parse(json['updatedAt']) : null,
      isActive: json['isActive'] as bool? ?? true,
    );
  }

  /// Create a copy with modified fields
  GovernmentScheme copyWith({
    String? id,
    String? name,
    String? description,
    String? category,
    String? imageUrl,
    String? eligibility,
    List<String>? requiredDocuments,
    List<String>? applicationSteps,
    String? officialWebsiteUrl,
    DateTime? deadline,
    String? state,
    String? ministry,
    double? benefitAmount,
    int? totalBeneficiaries,
    DateTime? createdAt,
    DateTime? updatedAt,
    bool? isActive,
  }) {
    return GovernmentScheme(
      id: id ?? this.id,
      name: name ?? this.name,
      description: description ?? this.description,
      category: category ?? this.category,
      imageUrl: imageUrl ?? this.imageUrl,
      eligibility: eligibility ?? this.eligibility,
      requiredDocuments: requiredDocuments ?? this.requiredDocuments,
      applicationSteps: applicationSteps ?? this.applicationSteps,
      officialWebsiteUrl: officialWebsiteUrl ?? this.officialWebsiteUrl,
      deadline: deadline ?? this.deadline,
      state: state ?? this.state,
      ministry: ministry ?? this.ministry,
      benefitAmount: benefitAmount ?? this.benefitAmount,
      totalBeneficiaries: totalBeneficiaries ?? this.totalBeneficiaries,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      isActive: isActive ?? this.isActive,
    );
  }
}

/// 👤 User Profile Model
class UserProfile {
  final String uid;
  final String email;
  final String? firstName;
  final String? lastName;
  final String? phoneNumber;
  final String? state;
  final String? district;
  final String? userType; // Student, Farmer, JobSeeker, etc.
  final List<String> bookmarkedSchemes;
  final List<String> appliedSchemes;
  final String? profileImageUrl;
  final String language; // 'en', 'hi', etc.
  final bool notificationsEnabled;
  final DateTime createdAt;
  final DateTime? lastLogin;

  UserProfile({
    required this.uid,
    required this.email,
    this.firstName,
    this.lastName,
    this.phoneNumber,
    this.state,
    this.district,
    this.userType,
    this.bookmarkedSchemes = const [],
    this.appliedSchemes = const [],
    this.profileImageUrl,
    this.language = 'en',
    this.notificationsEnabled = true,
    required this.createdAt,
    this.lastLogin,
  });

  Map<String, dynamic> toJson() => {
    'uid': uid,
    'email': email,
    'firstName': firstName,
    'lastName': lastName,
    'phoneNumber': phoneNumber,
    'state': state,
    'district': district,
    'userType': userType,
    'bookmarkedSchemes': bookmarkedSchemes,
    'appliedSchemes': appliedSchemes,
    'profileImageUrl': profileImageUrl,
    'language': language,
    'notificationsEnabled': notificationsEnabled,
    'createdAt': createdAt.toIso8601String(),
    'lastLogin': lastLogin?.toIso8601String(),
  };

  factory UserProfile.fromJson(Map<String, dynamic> json) {
    return UserProfile(
      uid: json['uid'] as String,
      email: json['email'] as String,
      firstName: json['firstName'] as String?,
      lastName: json['lastName'] as String?,
      phoneNumber: json['phoneNumber'] as String?,
      state: json['state'] as String?,
      district: json['district'] as String?,
      userType: json['userType'] as String?,
      bookmarkedSchemes: List<String>.from(json['bookmarkedSchemes'] as List? ?? []),
      appliedSchemes: List<String>.from(json['appliedSchemes'] as List? ?? []),
      profileImageUrl: json['profileImageUrl'] as String?,
      language: json['language'] as String? ?? 'en',
      notificationsEnabled: json['notificationsEnabled'] as bool? ?? true,
      createdAt: DateTime.parse(json['createdAt'] as String),
      lastLogin: json['lastLogin'] != null ? DateTime.parse(json['lastLogin']) : null,
    );
  }

  UserProfile copyWith({
    String? uid,
    String? email,
    String? firstName,
    String? lastName,
    String? phoneNumber,
    String? state,
    String? district,
    String? userType,
    List<String>? bookmarkedSchemes,
    List<String>? appliedSchemes,
    String? profileImageUrl,
    String? language,
    bool? notificationsEnabled,
    DateTime? createdAt,
    DateTime? lastLogin,
  }) {
    return UserProfile(
      uid: uid ?? this.uid,
      email: email ?? this.email,
      firstName: firstName ?? this.firstName,
      lastName: lastName ?? this.lastName,
      phoneNumber: phoneNumber ?? this.phoneNumber,
      state: state ?? this.state,
      district: district ?? this.district,
      userType: userType ?? this.userType,
      bookmarkedSchemes: bookmarkedSchemes ?? this.bookmarkedSchemes,
      appliedSchemes: appliedSchemes ?? this.appliedSchemes,
      profileImageUrl: profileImageUrl ?? this.profileImageUrl,
      language: language ?? this.language,
      notificationsEnabled: notificationsEnabled ?? this.notificationsEnabled,
      createdAt: createdAt ?? this.createdAt,
      lastLogin: lastLogin ?? this.lastLogin,
    );
  }
}

/// 🔔 Notification Model
class AppNotification {
  final String id;
  final String userId;
  final String title;
  final String message;
  final String type; // 'deadline', 'new_scheme', 'eligibility', 'reminder'
  final String? schemeId;
  final DateTime createdAt;
  final bool isRead;
  final String? deepLink;

  AppNotification({
    required this.id,
    required this.userId,
    required this.title,
    required this.message,
    required this.type,
    this.schemeId,
    required this.createdAt,
    this.isRead = false,
    this.deepLink,
  });

  Map<String, dynamic> toJson() => {
    'id': id,
    'userId': userId,
    'title': title,
    'message': message,
    'type': type,
    'schemeId': schemeId,
    'createdAt': createdAt.toIso8601String(),
    'isRead': isRead,
    'deepLink': deepLink,
  };

  factory AppNotification.fromJson(Map<String, dynamic> json) {
    return AppNotification(
      id: json['id'] as String,
      userId: json['userId'] as String,
      title: json['title'] as String,
      message: json['message'] as String,
      type: json['type'] as String,
      schemeId: json['schemeId'] as String?,
      createdAt: DateTime.parse(json['createdAt'] as String),
      isRead: json['isRead'] as bool? ?? false,
      deepLink: json['deepLink'] as String?,
    );
  }
}
