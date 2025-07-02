import 'package:ae_indent/l10n/app_localization.dart';
import 'package:ae_indent/src/res/colors/app_colors.dart';
import 'package:ae_indent/src/res/components/appbar_widgets.dart';
import 'package:ae_indent/src/utils/routes/routes_name.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

class LoadShift extends StatelessWidget {

  final String date;
  final String empId;
  final String assignedEmail;

  const LoadShift({super.key, required this.date, required this.empId, required this.assignedEmail});

  @override
  Widget build(BuildContext context) {

    final AppbarWidgets appbarWidgets = AppbarWidgets();

    return Scaffold(
      backgroundColor: AppColors.whiteColor,
      appBar: AppBar(
          leading: appbarWidgets.leadingBackButton(
              onPressed: ()=> Navigator.pop(context)
          ),
          title: appbarWidgets.appbarTitle(
              title: AppLocalizations.of(context)!.load
          ),
          centerTitle: true,
          forceMaterialTransparency: true
      ),
      body: ListView(
        padding: EdgeInsets.symmetric(
            vertical: MediaQuery.sizeOf(context).height * 0.045,
          horizontal: MediaQuery.sizeOf(context).width * 0.05
        ),
        children: <Widget>[
          ListTile(
            onTap: ()=> Navigator.pushNamed(context, RoutesName.addLoadActivity, arguments: <String>[date, '1', empId, assignedEmail]),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(15)
            ),
            tileColor: AppColors.primaryColor,
            title: Text(
                '${AppLocalizations.of(context)!.shift} 1',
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
              onTap: ()=> Navigator.pushNamed(context, RoutesName.addLoadActivity, arguments: <String>[date, '2', empId, assignedEmail]),
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(15)
              ),
              tileColor: AppColors.primaryColor,
              title: Text(
                  '${AppLocalizations.of(context)!.shift} 2',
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
    );

  }

}