class ProfileUpdateEntity {
  final String avatar;
  final String name;
  final String bio;
  final String gender;
  final DateTime birthdate;

  ProfileUpdateEntity({
    required this.avatar,
    required this.name,
    required this.bio,
    required this.gender,
    required this.birthdate,
  });
}
