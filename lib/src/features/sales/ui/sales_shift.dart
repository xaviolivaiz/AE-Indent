import 'package:ae_indent/src/res/colors/app_colors.dart';
import 'package:ae_indent/src/res/components/appbar_widgets.dart';
import 'package:ae_indent/src/utils/routes/routes_name.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

class SalesShift extends StatelessWidget {

  final String date;
  final String empId;

  const SalesShift({super.key, required this.date, required this.empId});

  @override
  Widget build(BuildContext context) {

    final AppbarWidgets appbarWidgets = AppbarWidgets();

    return PopScope(
        canPop: false,
      onPopInvoked: (bool val)=> Navigator.pushNamed(context, RoutesName.saleDateActivity, arguments: empId),
      child: Scaffold(
          backgroundColor: AppColors.whiteColor,
          appBar: AppBar(
              leading: appbarWidgets.leadingBackButton(
                  onPressed: ()=> Navigator.pushNamed(context, RoutesName.saleDateActivity, arguments: empId)
              ),
              title: appbarWidgets.appbarTitle(
                  title: 'Sales'
              ),
              centerTitle: true,
              forceMaterialTransparency: true
          ),
          body: ListView(
            shrinkWrap: true,
              padding: EdgeInsets.symmetric(
                  vertical: MediaQuery.sizeOf(context).height * 0.045,
                  horizontal: MediaQuery.sizeOf(context).width * 0.05
              ),
              children: <Widget>[
                ListTile(
                    onTap: ()=> Navigator.pushNamed(context, RoutesName.salesOutletActivity, arguments: <String>[date, '1', empId]),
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
                    height: MediaQuery.sizeOf(context).height * 0.03
                ),
                ListTile(
                    onTap: ()=> Navigator.pushNamed(context, RoutesName.salesOutletActivity, arguments: <String>[date, '2', empId]),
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