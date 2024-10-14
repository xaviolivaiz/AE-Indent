import 'package:ae_indent/src/features/auth/reposiory/auth_repository.dart';
import 'package:ae_indent/src/utils/routes/routes_name.dart';
import 'package:ae_indent/src/utils/utils.dart';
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

        Navigator.pushNamed(context, RoutesName.homeActivity);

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

    final double screenWidth = Utils.getActivityScreenWidth(context);

    return Scaffold(
      body: Center(
        child: SvgPicture.asset(
          'assets/images/app_logo.svg',
          width: screenWidth / 1.3
        )
      )
    );

  }

}