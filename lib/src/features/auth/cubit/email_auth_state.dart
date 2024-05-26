import 'package:meta/meta.dart';

@immutable
abstract class EmailAuthState{}

abstract class EmailActionState extends EmailAuthState{}

class EmailAuthInitialState extends EmailAuthState{}

class CreateUserLoadingState extends EmailAuthState{}

class CreateUserSuccessState extends EmailAuthState{}

class CreateUserFailedState extends EmailAuthState{

  final String error;

  CreateUserFailedState(this.error);

}

class EmailLoginLoadingState extends EmailAuthState{}

class EmailLoginSuccessState extends EmailAuthState{}

class EmailLoginFailedState extends EmailAuthState{

  final String error;

  EmailLoginFailedState(this.error);

}

class NavigateToAccountState extends EmailActionState{}