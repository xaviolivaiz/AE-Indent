import 'package:ae_indent/l10n/app_localization.dart';
import 'package:ae_indent/src/res/colors/app_colors.dart';
import 'package:ae_indent/src/res/custom_fonts.dart';
import 'package:ae_indent/src/utils/routes/routes_name.dart';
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
    Future<dynamic>.delayed(const Duration(seconds: 3), ()=> Navigator.pushNamed(context, RoutesName.productsActivity));

  }

  @override
  Widget build(BuildContext context) {

    return PopScope(
        canPop: false,
        onPopInvokedWithResult: (bool val, Object? res)=> Navigator.pushNamed(context, RoutesName.employeeHomeActivity),
      child: Scaffold(
        backgroundColor: AppColors.primaryColor,
        body: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              SvgPicture.asset(
                  'assets/images/verified.svg'
              ),
              Text(
                  AppLocalizations.of(context)!.successful,
                  style: TextStyle(
                      fontSize: 17.sp,
                      fontFamily: CustomFonts.creatoDisplay,
                      fontWeight: FontWeight.w800,
                      color: AppColors.whiteColor
                  )
              ),
              SizedBox(
                  height: MediaQuery.sizeOf(context).height * 0.01
              ),
              Center(
                  child: Text(
                      AppLocalizations.of(context)!.successfullyAssignedProducts,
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