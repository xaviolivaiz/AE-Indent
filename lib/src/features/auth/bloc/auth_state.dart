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