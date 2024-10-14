import 'package:meta/meta.dart';

@immutable
abstract class AuthEvent{}

class LoginEvent extends AuthEvent{

  final String email;
  final String password;

  LoginEvent({required this.email, required this.password});

}

class VerifyEmailEvent extends AuthEvent{

  final String email;

  VerifyEmailEvent({required this.email});

}

class SendOtpEvent extends AuthEvent{

  final String email;

  SendOtpEvent({required this.email});

}

class CompleteCountdownEvent extends AuthEvent{}

class SaveOtpEvent extends AuthEvent{

  final String otpCode;

  SaveOtpEvent({required this.otpCode});

}

class RegistrationEvent extends AuthEvent{

  final Map<String,dynamic> data;

  RegistrationEvent({required this.data});

}

class ReSendOtpEvent extends AuthEvent{

  final String email;

  ReSendOtpEvent({required this.email});

}

class FetchSavedUsersEvent extends AuthEvent{}

class LogoutEvent extends AuthEvent{}