class UserSession {
  const UserSession({
    required this.id,
    required this.name,
    required this.email,
  });

  final String id;
  final String name;
  final String email;

  factory UserSession.fromJson(
    Map<String, dynamic> json, {
    required String fallbackEmail,
  }) {
    return UserSession(
      id:
          json['sid']?.toString() ??
          json['student_id']?.toString() ??
          json['custom_id']?.toString() ??
          json['tid']?.toString() ??
          '',
      name:
          json['name']?.toString() ??
          json['fullName']?.toString() ??
          json['studentName']?.toString() ??
          'Student',
      email:
          json['gmail']?.toString() ??
          json['email']?.toString() ??
          fallbackEmail,
    );
  }
}
