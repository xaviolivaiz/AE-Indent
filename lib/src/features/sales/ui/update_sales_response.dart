import 'package:ae_indent/l10n/app_localization.dart';
import 'package:ae_indent/src/res/colors/app_colors.dart';
import 'package:ae_indent/src/res/custom_fonts.dart';
import 'package:ae_indent/src/utils/routes/routes_name.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

class UpdateSalesResponse extends StatefulWidget {
  const UpdateSalesResponse({super.key});

  @override
  State<UpdateSalesResponse> createState() => _UpdateSalesResponseState();
}

class _UpdateSalesResponseState extends State<UpdateSalesResponse> {

  @override
  void initState() {

    super.initState();
    Future<dynamic>.delayed(const Duration(seconds: 3), ()=> Navigator.pushNamed(context, RoutesName.employeeHomeActivity));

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
                Center(
                  child: Text(
                      '${AppLocalizations.of(context)!.successfullyPayment}\n${AppLocalizations.of(context)!.updated}',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                          fontSize: 17.sp,
                          fontFamily: CustomFonts.creatoDisplay,
                          fontWeight: FontWeight.w800,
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