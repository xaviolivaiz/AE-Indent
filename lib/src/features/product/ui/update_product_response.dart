import 'package:ae_indent/src/res/colors/app_colors.dart';
import 'package:ae_indent/src/res/custom_fonts.dart';
import 'package:ae_indent/src/utils/routes/routes_name.dart';
import 'package:ae_indent/src/utils/utils.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

class UpdateProductResponse extends StatefulWidget {
  const UpdateProductResponse({super.key});

  @override
  State<UpdateProductResponse> createState() => _UpdateProductResponseState();
}

class _UpdateProductResponseState extends State<UpdateProductResponse> {

  @override
  void initState() {

    super.initState();
    Future<dynamic>.delayed(const Duration(seconds: 3), ()=> Navigator.pushNamed(context, RoutesName.homeActivity));

  }

  @override
  Widget build(BuildContext context) {

    final double screenHeight = Utils.getActivityScreenHeight(context);

    return PopScope(
        onPopInvoked: (bool val)=> Navigator.pushNamed(context, RoutesName.homeActivity),
      child: Scaffold(
        backgroundColor: AppColors.primaryColor,
        body: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              SvgPicture.asset(
                  'assets/images/verified.svg'
              ),
              Text(
                  'Successful',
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
                      'Successfully Assigned Products',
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