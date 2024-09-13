import 'dart:async';

import 'package:ae_indent/src/features/auth/bloc/auth_event.dart';
import 'package:ae_indent/src/features/auth/bloc/auth_state.dart';
import 'package:ae_indent/src/features/auth/reposiory/auth_repository.dart';
import 'package:ae_indent/src/models/login_response_model.dart';
import 'package:ae_indent/src/models/verify_email_response_model.dart';
import 'package:ae_indent/src/res/colors/app_colors.dart';
import 'package:ae_indent/src/utils/utils.dart';
import 'package:bloc/bloc.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState>{

  final AuthRepository _authRepository = AuthRepository();

  AuthBloc() : super(AuthInitialState()){
    on<LoginEvent>(_loginEvent);
    on<VerifyEmailEvent>(_verifyEmailEvent);
  }

  FutureOr<void> _loginEvent(LoginEvent event, Emitter<AuthState> emit) async {

    emit(LoggingInState());

    final LoginResponseModel response = await _authRepository.login(
        email: event.email,
      password: event.password
    );

    if(bool.parse(response.status.toString()) == true){

      emit(LoginSuccessState());
      emit(LoggedInNavigationState());

    }else{

      emit(LoginErrorState());
      emit(LogInFailureToastState());
      Utils.toastMessage(
          message: response.message.toString(),
          bgColor: AppColors.errorBgColor
      );

    }

  }

  FutureOr<void> _verifyEmailEvent(VerifyEmailEvent event, Emitter<AuthState> emit) async {

    emit(VerifyingEmailState());

    final VerifyEmailResponseModel response = await _authRepository.verifyEmail(event.email);

    if(bool.parse(response.status.toString()) == true){

      emit(VerifyEmailSuccessState());
      emit(VerifiedEmailNavigationState());

    }else{

      emit(VerifyEmailErrorState());
      emit(VerifyEmailFailureToastState());
      Utils.toastMessage(
          message: response.message.toString(),
          bgColor: AppColors.errorBgColor
      );

    }

  }

}