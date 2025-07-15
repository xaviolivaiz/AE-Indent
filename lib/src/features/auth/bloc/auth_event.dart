import 'package:meta/meta.dart';

@immutable
abstract class AuthEvent{}

class LoginEvent extends AuthEvent{

  final String email;
  final String password;

  LoginEvent({required this.email, required this.password});

}

class RegistrationEvent extends AuthEvent{

  final Map<String,dynamic> data;

  RegistrationEvent({required this.data});

}

class FetchSavedUsersEvent extends AuthEvent{}

class LogoutEvent extends AuthEvent{}

class FetchPasswordEvent extends AuthEvent{

  final String type;

  FetchPasswordEvent({required this.type});

}