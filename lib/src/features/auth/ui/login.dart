import 'package:ae_indent/src/features/auth/cubit/email_auth_cubit.dart';
import 'package:ae_indent/src/features/auth/cubit/email_auth_state.dart';
import 'package:ae_indent/src/features/auth/cubit/google_auth_cubit.dart';
import 'package:ae_indent/src/features/auth/cubit/google_auth_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class Login extends StatefulWidget {
  const Login({super.key});

  @override
  State<Login> createState() => _LoginState();
}

class _LoginState extends State<Login> {

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      body: Column(
        children: <Widget>[
          BlocConsumer<EmailAuthCubit, EmailAuthState>(
            listener: (BuildContext context, EmailAuthState state){},
              builder: (BuildContext context, EmailAuthState state){

                return InkWell(
                  onTap: state is EmailLoginLoadingState ? null : ()=> context.read<EmailAuthCubit>().emailLogin(email: '', password: ''),
                  child: state is EmailLoginLoadingState ? const CircularProgressIndicator() :
                  const Text(
                      'Log in'
                  )
                );

              }
          ),
          Center(
            child: BlocConsumer<GoogleAuthCubit, GoogleAuthState>(
              listener: (BuildContext context, GoogleAuthState state){},
              builder: (BuildContext context, GoogleAuthState state){

                return InkWell(
                  onTap: state is GoogleAuthLoadingState ? null : ()=> context.read<GoogleAuthCubit>().googleLogin(),
                  child: state is GoogleAuthLoadingState ? const CircularProgressIndicator() :
                  const Text(
                      'Google Log in'
                  )
                );

              }
            )
          )
        ]
      )
    );

  }

}