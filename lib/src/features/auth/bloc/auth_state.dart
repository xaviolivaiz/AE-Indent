import 'package:ae_indent/src/models/api_models/get_password_model.dart';
import 'package:ae_indent/src/models/local_models/user_data_model.dart';
import 'package:meta/meta.dart';

@immutable
abstract class AuthState{}

abstract class AuthActionState extends AuthState{}

class AuthInitialState extends AuthState{}

class LoggingInState extends AuthState{}

class LoginSuccessState extends AuthState{}

class LoginErrorState extends AuthState{}

class LoggedInNavigationState extends AuthActionState{

  final bool isAdmin;
  final bool isSalesEmployee;

  LoggedInNavigationState({required this.isAdmin, required this.isSalesEmployee});

}

class LogInFailureToastState extends AuthActionState{}

class VerifyingEmailState extends AuthState{}

class VerifyEmailErrorState extends AuthState{

  final String message;

  VerifyEmailErrorState({required this.message});

}

class VerifiedEmailNavigationState extends AuthActionState{}

class VerifyEmailFailureToastState extends AuthActionState{

  final String message;

  VerifyEmailFailureToastState({required this.message});

}

class SendingOtpState extends AuthState{}

class FailedOtpState extends AuthState{

  final String message;

  FailedOtpState({required this.message});

}

class FailedOtpToastState extends AuthActionState{

  final String message;

  FailedOtpToastState({required this.message});

}

class CountDownCompletedState extends AuthState{}

class OtpSavedState extends AuthState{}

class RegisteringState extends AuthState{}

class RegistrationSuccessState extends AuthState{}

class RegistrationErrorState extends AuthState{}

class RegistrationSuccessNavigationState extends AuthActionState{}

class RegistrationFailedToastState extends AuthActionState{

  final String message;

  RegistrationFailedToastState({required this.message});

}

class FetchingSavedUsersState extends AuthState{}

class FetchedSavedUsersState extends AuthState{

  final UserDataModel items;

  FetchedSavedUsersState({required this.items});

}

class FetchSavedUsersErrorState extends AuthState{

  final String message;

  FetchSavedUsersErrorState({required this.message});

}

class LoggingOutState extends AuthState{}

class LoggedOutState extends AuthState{}

class LogoutErrorState extends AuthState{}

class LogoutSuccessNavigationState extends AuthActionState{}

class LogoutFailedToastState extends AuthActionState{

  final String message;

  LogoutFailedToastState({required this.message});

}

class SavingUsersDataState extends AuthState{}

class SavedUsersDataState extends AuthState{}

class SaveUsersDataErrorState extends AuthState{}

class FetchingPasswordState extends AuthState{}

class FetchedPasswordState extends AuthState{

  final GetPasswordModel items;

  FetchedPasswordState({required this.items});

}

class FetchPasswordErrorState extends AuthState{

  final String message;

  FetchPasswordErrorState({required this.message});

}