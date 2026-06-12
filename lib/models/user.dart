class AppUser {
  final String name;
  final String email;
  final String about;
  final String avatar; 
   final String? avatarUrl;      // profile photo URL
  final String? department;     // e.g. "Faculty of Engineering"
  final String? role;  // initials or URL later
  final bool isAdmin;

  const AppUser({
    required this.name,
    required this.email,
    required this.about,
    required this.avatar,
    this.avatarUrl,
    this.department,
    this.role,
    required this.isAdmin,
  });
}