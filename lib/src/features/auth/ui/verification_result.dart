import 'package:ae_indent/src/res/colors/app_colors.dart';
import 'package:ae_indent/src/res/custom_fonts.dart';
import 'package:ae_indent/src/utils/routes/routes_name.dart';
import 'package:ae_indent/src/utils/utils.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

class VerificationResult extends StatefulWidget {
  const VerificationResult({super.key});

  @override
  State<VerificationResult> createState() => _VerificationResultState();
}

class _VerificationResultState extends State<VerificationResult> {

  @override
  void initState() {

    super.initState();
    Future<dynamic>.delayed(const Duration(seconds: 3), ()=> Navigator.pushNamed(context, RoutesName.loginActivity));

  }

  @override
  Widget build(BuildContext context) {

    final double screenHeight = Utils.getActivityScreenHeight(context);

    return PopScope(
        onPopInvoked: (bool val)=>Navigator.pushNamed(context, RoutesName.loginActivity),
      child: Scaffold(
        backgroundColor: AppColors.primaryColor,
        body: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            SvgPicture.asset(
              'assets/images/verified.svg'
            ),
            Text(
                'Your Gmail is Verified',
                style: TextStyle(
                    fontSize: 17.sp,
                    fontFamily: CustomFonts.creatoDisplay,
                    fontWeight: FontWeight.w800,
                    color: AppColors.whiteColor
                )
            ),
            SizedBox(
                height: screenHeight * 0.01
            ),
            Center(
              child: Text(
                  'You will be redirected to the main page in a\nfew moments',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                      fontSize: 13.sp,
                      fontFamily: CustomFonts.airbnbCerealWBk,
                      fontWeight: FontWeight.w400,
                      color: AppColors.whiteColor
                  )
              )
            )
          ]
        )
      )
    );

  }

}