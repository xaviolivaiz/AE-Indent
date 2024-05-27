import 'dart:developer';

import 'package:ae_indent/src/features/auth/cubit/google_auth_state.dart';
import 'package:ae_indent/src/res/data_urls/api_collections.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_sign_in/google_sign_in.dart';

class GoogleAuthCubit extends Cubit<GoogleAuthState>{

  GoogleAuthCubit() : super(GoogleAuthInitialState());

  final GoogleSignIn _googleSignIn = GoogleSignIn();
  final FirebaseAuth _firebaseAuth = FirebaseAuth.instance;

  Future<void> googleLogin() async{

    emit(GoogleAuthLoadingState());

    try{

      final GoogleSignInAccount? userAccount = await _googleSignIn.signIn();

      //user dismissed the account
      if(userAccount == null) {
        return;
      }

      final GoogleSignInAuthentication googleAuth = await userAccount.authentication;

      final OAuthCredential credential = GoogleAuthProvider.credential(
        accessToken: googleAuth.accessToken,
        idToken: googleAuth.idToken
      );

      final QuerySnapshot<Map<String, dynamic>> checkEmail = await FirebaseFirestore.instance.collection(ApiCollections.adminDataCollection).where('email', isEqualTo: userAccount.email).get().timeout(const Duration(seconds: 15));
      final bool isAdmin = checkEmail.docs.isEmpty ? false : true;

      if(isAdmin){

        final UserCredential userCredential = await _firebaseAuth.signInWithCredential(credential);
        emit(GoogleAuthSuccessState(userCredential.user!));
        emit(NavigateToAdminAccountState());

      }else{

        emit(GoogleAuthFailedState('not a admin'));
        log('not a admin');

      }

    }catch(e){

      emit(GoogleAuthFailedState(e.toString()));
      log(e.toString());
      await googleSignOut();

    }

  }

  Future<void> googleSignOut() async{

    emit(GoogleSignOutLoadingState());

    try{

      await _googleSignIn.signOut();

      emit(GoogleSignOutSuccessState());
      emit(NavigateToLoginState());

    }catch(e){

      emit(GoogleSignOutFailedState());

    }

  }

}