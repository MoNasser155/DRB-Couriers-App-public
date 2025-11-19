class UpdateProfileParams {
  final String userId;
  final String? username;
  final String? email;
  final String? phone;
  final String? imageUrl;

  UpdateProfileParams({
    required this.userId,
    this.username,
    this.email,
    this.phone,
    this.imageUrl,
  });

  Map<String, dynamic> toMap() {
    final map = <String, dynamic>{};
    if (username != null) map['username'] = username;
    if (email != null) map['email'] = email;
    if (phone != null) map['phone'] = phone;
    if (imageUrl != null) map['imageUrl'] = imageUrl;
    return map;
  }
}
