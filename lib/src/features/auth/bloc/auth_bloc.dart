import 'dart:async';

import 'package:ae_indent/src/features/auth/bloc/auth_event.dart';
import 'package:ae_indent/src/features/auth/bloc/auth_state.dart';
import 'package:ae_indent/src/features/auth/repository/auth_repository.dart';
import 'package:ae_indent/src/models/api_models/login_response_model.dart';
import 'package:ae_indent/src/models/api_models/registration_response_model.dart';
import 'package:ae_indent/src/models/api_models/send_otp_response_model.dart';
import 'package:ae_indent/src/models/api_models/verify_email_response_model.dart';
import 'package:ae_indent/src/models/local_models/user_data_model.dart';
import 'package:ae_indent/src/res/colors/app_colors.dart';
import 'package:ae_indent/src/utils/utils.dart';
import 'package:bloc/bloc.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState>{

  final AuthRepository _authRepository = AuthRepository();

  AuthBloc() : super(AuthInitialState()){
    on<LoginEvent>(_loginEvent);
    on<VerifyEmailEvent>(_verifyEmailEvent);
    on<SendOtpEvent>(_sendOtpEvent);
    on<CompleteCountdownEvent>(_completeCountdownEvent);
    on<SaveOtpEvent>(_saveOtpEvent);
    on<RegistrationEvent>(_registerEvent);
    on<FetchSavedUsersEvent>(_fetchSavedUsersEvent);
    on<LogoutEvent>(_logoutEvent);
  }

  bool _countdownCompleted = false;
  String _userOtpCode = '0';

  bool get countdownCompleted => _countdownCompleted;
  String get userOtpCode => _userOtpCode;

  FutureOr<void> _loginEvent(LoginEvent event, Emitter<AuthState> emit) async {

    try{

      emit(LoggingInState());
      emit(SavingUsersDataState());

      final LoginResponseModel response = await _authRepository.login(
          email: event.email,
          password: event.password
      );

      if(bool.parse(response.status.toString()) == true){

        final Map<String, dynamic> data = response.data!.toJson();

        await _authRepository.saveUser(data);
        await _authRepository.setUserLogged(true);
        emit(LoginSuccessState());
        emit(SavedUsersDataState());
        emit(LoggedInNavigationState(
          isAdmin: response.data!.type.toString() == 'owner'
        ));

      }else{

        emit(LoginErrorState());
        emit(SaveUsersDataErrorState());
        emit(LogInFailureToastState());
        Utils.toastMessage(
            message: response.message.toString(),
            bgColor: AppColors.errorBgColor
        );

      }

    }catch(e){

      emit(LoginErrorState());
      emit(SaveUsersDataErrorState());
      emit(LogInFailureToastState());

    }

  }

  FutureOr<void> _verifyEmailEvent(VerifyEmailEvent event, Emitter<AuthState> emit) async {

    try{

      emit(VerifyingEmailState());

      final VerifyEmailResponseModel response = await _authRepository.verifyEmail(event.email);

      if(bool.parse(response.status.toString()) == false){

        emit(VerifyEmailSuccessState(
            responseData: response
        ));
        emit(VerifiedEmailNavigationState());

      }else{

        emit(VerifyEmailErrorState(
            message: response.message.toString()
        ));

        emit(VerifyEmailFailureToastState(
            message: response.message.toString()
        ));

      }

    }catch(e){

      emit(VerifyEmailErrorState(
          message: 'Something went wrong with server'
      ));
      emit(VerifyEmailFailureToastState(
          message: 'Something went wrong with server'
      ));

    }

  }

  FutureOr<void> _sendOtpEvent(SendOtpEvent event, Emitter<AuthState> emit) async {

    try{

      emit(SendingOtpState());

      final SendOtpResponseModel response = await _authRepository.sendOtp(event.email);

      if(bool.parse(response.status.toString()) == true){

        emit(OtpSentSuccessState(
            responseData: response
        ));
        emit(NavigateToVerifyOtpState(
            responseData: response
        ));

      }else{

        emit(FailedOtpState(
            message: response.message.toString()
        ));

        emit(FailedOtpToastState(
            message: response.message.toString()
        ));

      }

    }catch(e){

      emit(FailedOtpState(
          message: 'Something went wrong with server'
      ));
      emit(FailedOtpToastState(
          message: 'Something went wrong with server'
      ));

    }

  }

  FutureOr<void> _completeCountdownEvent(CompleteCountdownEvent event, Emitter<AuthState> emit) async {

    _countdownCompleted = true;

    emit(CountDownCompletedState());

  }

  FutureOr<void> _saveOtpEvent(SaveOtpEvent event, Emitter<AuthState> emit) async {

    _countdownCompleted = false;

    _userOtpCode = event.otpCode;

    emit(CountDownCompletedState());

  }

  FutureOr<void> _registerEvent(RegistrationEvent event, Emitter<AuthState> emit) async {

    try{

      emit(RegisteringState());

      final RegistrationResponseModel response = await _authRepository.register(event.data);

      if(bool.parse(response.status.toString()) == true){

        emit(RegistrationSuccessState());
        emit(RegistrationSuccessNavigationState());

      }else{

        emit(RegistrationErrorState());
        emit(RegistrationFailedToastState(
            message: response.message.toString()
        ));

      }

    }catch(e){

      emit(RegistrationErrorState());
      emit(RegistrationFailedToastState(
          message: 'Something went wrong'
      ));

    }

  }

  FutureOr<void> _fetchSavedUsersEvent(FetchSavedUsersEvent event, Emitter<AuthState> emit) async{

    emit(FetchingSavedUsersState());

    await _authRepository.fetchSavedUser().then((UserDataModel val){

      emit(FetchedSavedUsersState(
          items: val
      ));

    }).onError((Object? err, StackTrace trace){

      emit(FetchSavedUsersErrorState(
          message: err.toString())
      );

    });

  }

  FutureOr<void> _logoutEvent(LogoutEvent event, Emitter<AuthState> emit) async{

    emit(LoggingOutState());

    await _authRepository.setUserLogged(false).then((void val) async {

      await _authRepository.deleteUserData().then((void val){

        emit(LoggedOutState());

        emit(LogoutSuccessNavigationState());

      }).onError((Object? err, StackTrace trace){

        emit(LogoutErrorState());

        emit(LogoutFailedToastState(
            message: err.toString()
        ));

      });

    }).onError((Object? err, StackTrace trace){

      emit(LogoutErrorState());

      emit(LogoutFailedToastState(
          message: err.toString()
      ));

    });

  }

}