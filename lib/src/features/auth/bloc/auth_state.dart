import 'package:ae_indent/src/models/api_models/send_otp_response_model.dart';
import 'package:ae_indent/src/models/api_models/verify_email_response_model.dart';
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

  LoggedInNavigationState({required this.isAdmin});

}

class LogInFailureToastState extends AuthActionState{}

class VerifyingEmailState extends AuthState{}

class VerifyEmailSuccessState extends AuthState{

  final VerifyEmailResponseModel responseData;

  VerifyEmailSuccessState({required this.responseData});

}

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

class OtpSentSuccessState extends AuthState{

  final SendOtpResponseModel responseData;

  OtpSentSuccessState({required this.responseData});

}

class FailedOtpState extends AuthState{

  final String message;

  FailedOtpState({required this.message});

}

class FailedOtpToastState extends AuthActionState{

  final String message;

  FailedOtpToastState({required this.message});

}

class NavigateToVerifyOtpState extends AuthActionState{

  final SendOtpResponseModel responseData;

  NavigateToVerifyOtpState({required this.responseData});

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