import 'dart:async';

import 'package:ae_indent/src/features/auth/bloc/auth_event.dart';
import 'package:ae_indent/src/features/auth/bloc/auth_state.dart';
import 'package:ae_indent/src/features/auth/repository/auth_repository.dart';
import 'package:ae_indent/src/models/api_models/get_password_model.dart';
import 'package:ae_indent/src/models/api_models/login_response_model.dart';
import 'package:ae_indent/src/models/api_models/registration_response_model.dart';
import 'package:ae_indent/src/models/local_models/user_data_model.dart';
import 'package:ae_indent/src/res/colors/app_colors.dart';
import 'package:ae_indent/src/utils/utils.dart';
import 'package:bloc/bloc.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState>{

  final AuthRepository _authRepository = AuthRepository();

  AuthBloc() : super(AuthInitialState()){
    on<LoginEvent>(_loginEvent);
    on<RegistrationEvent>(_registerEvent);
    on<FetchSavedUsersEvent>(_fetchSavedUsersEvent);
    on<LogoutEvent>(_logoutEvent);
    on<FetchPasswordEvent>(_fetchPasswordEvent);
  }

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
          isAdmin: response.data!.type.toString() == 'owner',
            isSalesEmployee : response.data!.isShift ?? true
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

  FutureOr<void> _fetchPasswordEvent(FetchPasswordEvent event, Emitter<AuthState> emit) async{

    emit(FetchingPasswordState());

    await _authRepository.getPassword(type: event.type).then((GetPasswordModel val){

      emit(FetchedPasswordState(
          items: val
      ));

    }).onError((Object? err, StackTrace trace){

      emit(FetchPasswordErrorState(
          message: err.toString())
      );

    });

  }

}