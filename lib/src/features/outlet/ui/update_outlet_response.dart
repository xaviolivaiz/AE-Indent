import 'package:ae_indent/src/res/colors/app_colors.dart';
import 'package:ae_indent/src/res/custom_fonts.dart';
import 'package:ae_indent/src/utils/routes/routes_name.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

class UpdateOutletResponse extends StatefulWidget {
  const UpdateOutletResponse({super.key});

  @override
  State<UpdateOutletResponse> createState() => _AddOutletResponseState();
}

class _AddOutletResponseState extends State<UpdateOutletResponse> {

  @override
  void initState() {

    super.initState();
    Future<dynamic>.delayed(const Duration(seconds: 3), ()=> Navigator.pushNamed(context, RoutesName.outletActivity));

  }

  @override
  Widget build(BuildContext context) {

    return PopScope(
        canPop: false,
        onPopInvoked: (bool val)=> Navigator.pushNamed(context, RoutesName.outletActivity),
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
                          'Outlet Details\nUpdated',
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