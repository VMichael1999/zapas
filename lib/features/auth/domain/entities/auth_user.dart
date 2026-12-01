import 'package:equatable/equatable.dart';

class AuthUser extends Equatable {
  const AuthUser({
    required this.name,
    required this.email,
    required this.isGuest,
  });

  static const demo = AuthUser(
    name: 'Michael Dev',
    email: 'michaeldev@gmail.com',
    isGuest: false,
  );

  final String name;
  final String email;
  final bool isGuest;

  String get initials {
    final parts = name.trim().split(RegExp(r'\s+'));
    if (parts.length >= 2) {
      return '${parts[0][0]}${parts[1][0]}'.toUpperCase();
    }
    return name.isNotEmpty ? name.substring(0, name.length >= 2 ? 2 : 1).toUpperCase() : 'MD';
  }

  @override
  List<Object?> get props => [name, email, isGuest];
}
