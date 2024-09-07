import 'package:meta/meta.dart';

@immutable
abstract class AuthEvent{}

class LoginEvent extends AuthEvent{

  final String email;
  final String password;

  LoginEvent({required this.email, required this.password});

}