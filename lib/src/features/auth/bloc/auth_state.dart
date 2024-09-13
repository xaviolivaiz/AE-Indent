import 'package:meta/meta.dart';

@immutable
abstract class AuthState{}

abstract class AuthActionState extends AuthState{}

class AuthInitialState extends AuthState{}

class LoggingInState extends AuthState{}

class LoginSuccessState extends AuthState{}

class LoginErrorState extends AuthState{}

class LoggedInNavigationState extends AuthActionState{}

class LogInFailureToastState extends AuthActionState{}

class VerifyingEmailState extends AuthState{}

class VerifyEmailSuccessState extends AuthState{}

class VerifyEmailErrorState extends AuthState{}

class VerifiedEmailNavigationState extends AuthActionState{}

class VerifyEmailFailureToastState extends AuthActionState{}