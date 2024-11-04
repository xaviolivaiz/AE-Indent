import 'package:ae_indent/src/res/colors/app_colors.dart';
import 'package:ae_indent/src/res/components/appbar_widgets.dart';
import 'package:ae_indent/src/utils/routes/routes_name.dart';
import 'package:ae_indent/src/utils/utils.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

class LoadShift extends StatelessWidget {

  final String date;

  const LoadShift({super.key, required this.date});

  @override
  Widget build(BuildContext context) {

    final AppbarWidgets appbarWidgets = AppbarWidgets();
    final double screenHeight = Utils.getActivityScreenHeight(context);
    final double screenWidth = Utils.getActivityScreenWidth(context);

    return PopScope(
      onPopInvoked: (bool val)=> Navigator.pushNamed(context, RoutesName.homeActivity),
      child: Scaffold(
        backgroundColor: AppColors.whiteColor,
        appBar: AppBar(
            leading: appbarWidgets.leadingBackButton(
                onPressed: ()=> Navigator.pushNamed(context, RoutesName.loadDateActivity)
            ),
            title: appbarWidgets.appbarTitle(
                title: 'Load'
            ),
            centerTitle: true,
            forceMaterialTransparency: true
        ),
        body: ListView(
          padding: EdgeInsets.symmetric(
              vertical: screenHeight * 0.045,
            horizontal: screenWidth * 0.05
          ),
          children: <Widget>[
            ListTile(
              onTap: ()=> Navigator.pushNamed(context, RoutesName.addLoadActivity, arguments: <String>[date, '1']),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(15)
              ),
              tileColor: AppColors.primaryColor,
              title: Text(
                  'Shift 1',
                  style: GoogleFonts.inter(
                      color: AppColors.whiteColor,
                      fontWeight: FontWeight.w400,
                      fontSize: 13.sp
                  )
              ),
              trailing: const Icon(
                  Icons.arrow_forward_ios,
                  color: AppColors.whiteColor
              )
            ),
            SizedBox(
              height: screenHeight * 0.03
            ),
            ListTile(
                onTap: ()=> Navigator.pushNamed(context, RoutesName.addLoadActivity, arguments: <String>[date, '2']),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15)
                ),
                tileColor: AppColors.primaryColor,
                title: Text(
                    'Shift 2',
                    style: GoogleFonts.inter(
                        color: AppColors.whiteColor,
                        fontWeight: FontWeight.w400,
                        fontSize: 13.sp
                    )
                ),
                trailing: const Icon(
                    Icons.arrow_forward_ios,
                    color: AppColors.whiteColor
                )
            )
          ]
        )
      )
    );

  }

}