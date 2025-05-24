import 'dart:developer';

import 'package:ae_indent/src/features/auth/repository/auth_repository.dart';
import 'package:ae_indent/src/models/local_models/user_data_model.dart';
import 'package:ae_indent/src/utils/routes/routes_name.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class Splash extends StatefulWidget {
  const Splash({super.key});

  @override
  State<Splash> createState() => _SplashState();
}

class _SplashState extends State<Splash> {

  final AuthRepository _authRepository = AuthRepository();

  Future<void> _navigateToActivity(BuildContext context) async {

    await _authRepository.getUserLogged().then((bool val){

      if(val == false){

        Navigator.pushNamed(context, RoutesName.loginActivity);

      }else{

        _authRepository.fetchSavedUser().then((UserDataModel val){

          print((val.isShift ?? true).toString());

          if(val.type!.toLowerCase() == 'employee'){

            print((val.isShift ?? true).toString());

            if(val.isShift ?? true){

              Navigator.pushNamed(context, RoutesName.employeeHomeActivity);

            }else{

              Navigator.pushNamed(context, RoutesName.counterEmployeeHomeActivity);

            }

          }else{

            Navigator.pushNamed(context, RoutesName.adminHomeActivity);

          }

        });

      }

    });

  }

  @override
  void initState() {

    super.initState();


    Future<dynamic>.delayed(const Duration(seconds: 3), ()=> _navigateToActivity(context));

  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      body: Center(
        child: SvgPicture.asset(
          'assets/images/app_logo.svg',
          width: MediaQuery.sizeOf(context).width / 1.3
        )
      )
    );

  }

}