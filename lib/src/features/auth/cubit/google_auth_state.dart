import 'package:firebase_auth/firebase_auth.dart';

abstract class GoogleAuthState{}

abstract class GoogleAuthActionState extends GoogleAuthState{}

class GoogleAuthInitialState extends GoogleAuthState{}

class GoogleAuthLoadingState extends GoogleAuthState{}

class GoogleAuthSuccessState extends GoogleAuthState{

  final User user;

  GoogleAuthSuccessState(this.user);

}

class GoogleAuthFailedState extends GoogleAuthState{

  final String error;

  GoogleAuthFailedState(this.error);

}

class NavigateToAdminAccountState extends GoogleAuthActionState{}

class GoogleSignOutLoadingState extends GoogleAuthState{}

class GoogleSignOutSuccessState extends GoogleAuthState{}

class GoogleSignOutFailedState extends GoogleAuthState{}

class NavigateToLoginState extends GoogleAuthActionState{}