class UserEntity {
  final String email;
  final String passwordHash;

  UserEntity({required this.email, required this.passwordHash});

  Map<String, dynamic> toMap() => {
        'email': email,
        'passwordHash': passwordHash,
      };

  factory UserEntity.fromMap(Map<String, dynamic> map) => UserEntity(
        email: map['email'] as String,
        passwordHash: map['passwordHash'] as String,
      );
}
