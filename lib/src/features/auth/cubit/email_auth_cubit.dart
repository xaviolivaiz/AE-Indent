import 'dart:developer';

import 'package:ae_indent/src/features/auth/cubit/email_auth_state.dart';
import 'package:ae_indent/src/models/user_data_model.dart';
import 'package:ae_indent/src/res/data_urls/api_collections.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class EmailAuthCubit extends Cubit<EmailAuthState>{

  EmailAuthCubit() : super(EmailAuthInitialState());

  final FirebaseAuth _firebaseAuth = FirebaseAuth.instance;

  Future<void> createUser({required String email, required String password}) async{

    emit(CreateUserLoadingState());

    try{

      await _firebaseAuth.createUserWithEmailAndPassword(email: email, password: password).then((UserCredential value) async {

        final Map<String,dynamic> data = UsersDataModel(
            email: email,
            id: value.user?.uid,
            name: '',
            password: password,
            type: 'User',
            deviceToken: '0'
        ).toJson();

        await FirebaseFirestore.instance.collection(ApiCollections.userDataCollection).add(data).timeout(
            const Duration(seconds: 10)
        );

      });

      emit(CreateUserSuccessState());

    }catch(e){

      emit(CreateUserFailedState(e.toString()));

    }

  }

  Future<void> emailLogin({required String email, required String password}) async{

    emit(EmailLoginLoadingState());

    try{

      await _firebaseAuth.signInWithEmailAndPassword(
          email: email,
          password: password
      ).then((UserCredential value){

        emit(EmailLoginSuccessState());
        emit(NavigateToAccountState());

      });

    }catch (e){

      log(e.toString());

      emit(EmailLoginFailedState(e.toString()));

    }

  }

}