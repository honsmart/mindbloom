class UserModel {
  final String id;
  final String name;
  final String email;
  final String? photoUrl;
  final String? phone;
  final String? dateOfBirth;
  final bool isPremium;
  final bool pushNotificationsEnabled;
  final bool dailyAssertionReminder;
  final bool appPasswordEnabled;
  final bool faceIdEnabled;

  const UserModel({
    required this.id,
    required this.name,
    required this.email,
    this.photoUrl,
    this.phone,
    this.dateOfBirth,
    this.isPremium = false,
    this.pushNotificationsEnabled = true,
    this.dailyAssertionReminder = false,
    this.appPasswordEnabled = false,
    this.faceIdEnabled = false,
  });

  UserModel copyWith({
    String? id,
    String? name,
    String? email,
    String? photoUrl,
    String? phone,
    String? dateOfBirth,
    bool? isPremium,
    bool? pushNotificationsEnabled,
    bool? dailyAssertionReminder,
    bool? appPasswordEnabled,
    bool? faceIdEnabled,
  }) {
    return UserModel(
      id: id ?? this.id,
      name: name ?? this.name,
      email: email ?? this.email,
      photoUrl: photoUrl ?? this.photoUrl,
      phone: phone ?? this.phone,
      dateOfBirth: dateOfBirth ?? this.dateOfBirth,
      isPremium: isPremium ?? this.isPremium,
      pushNotificationsEnabled:
          pushNotificationsEnabled ?? this.pushNotificationsEnabled,
      dailyAssertionReminder:
          dailyAssertionReminder ?? this.dailyAssertionReminder,
      appPasswordEnabled: appPasswordEnabled ?? this.appPasswordEnabled,
      faceIdEnabled: faceIdEnabled ?? this.faceIdEnabled,
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'email': email,
        'photoUrl': photoUrl,
        'phone': phone,
        'dateOfBirth': dateOfBirth,
        'isPremium': isPremium,
        'pushNotificationsEnabled': pushNotificationsEnabled,
        'dailyAssertionReminder': dailyAssertionReminder,
        'appPasswordEnabled': appPasswordEnabled,
        'faceIdEnabled': faceIdEnabled,
      };

  factory UserModel.fromJson(Map<String, dynamic> json) => UserModel(
        id: json['id'] ?? '',
        name: json['name'] ?? '',
        email: json['email'] ?? '',
        photoUrl: json['photoUrl'],
        phone: json['phone'],
        dateOfBirth: json['dateOfBirth'],
        isPremium: json['isPremium'] ?? false,
        pushNotificationsEnabled: json['pushNotificationsEnabled'] ?? true,
        dailyAssertionReminder: json['dailyAssertionReminder'] ?? false,
        appPasswordEnabled: json['appPasswordEnabled'] ?? false,
        faceIdEnabled: json['faceIdEnabled'] ?? false,
      );
}
