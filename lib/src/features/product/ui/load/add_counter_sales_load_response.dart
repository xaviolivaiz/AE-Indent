import 'package:ae_indent/l10n/app_localization.dart';
import 'package:ae_indent/src/res/colors/app_colors.dart';
import 'package:ae_indent/src/res/custom_fonts.dart';
import 'package:ae_indent/src/utils/routes/routes_name.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

class AddCounterSalesLoadResponse extends StatefulWidget {
  const AddCounterSalesLoadResponse({super.key});

  @override
  State<AddCounterSalesLoadResponse> createState() => _AddCounterSalesLoadResponseState();
}

class _AddCounterSalesLoadResponseState extends State<AddCounterSalesLoadResponse> {

  @override
  void initState() {

    super.initState();
    Future<dynamic>.delayed(const Duration(seconds: 3), ()=> Navigator.pushNamed(context, RoutesName.counterEmployeeHomeActivity));

  }

  @override
  Widget build(BuildContext context) {

    return PopScope(
        canPop: false,
        onPopInvokedWithResult: (bool val, Object? res)=> Navigator.pushNamed(context, RoutesName.counterEmployeeHomeActivity),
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
                          '${AppLocalizations.of(context)!.newProduct}\n${AppLocalizations.of(context)!.added}',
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