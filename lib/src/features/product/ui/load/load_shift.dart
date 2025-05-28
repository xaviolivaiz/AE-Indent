import 'package:ae_indent/src/models/api_models/employee_data_model.dart';
import 'package:ae_indent/src/res/colors/app_colors.dart';
import 'package:ae_indent/src/res/components/appbar_widgets.dart';
import 'package:ae_indent/src/utils/routes/routes_name.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

class LoadShift extends StatelessWidget {

  final String date;
  final Data data;

  const LoadShift({super.key, required this.date, required this.data});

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
              title: 'Load'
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
            onTap: ()=> Navigator.pushNamed(context, RoutesName.addLoadActivity, arguments: <dynamic>[date, '1', data]),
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
              onTap: ()=> Navigator.pushNamed(context, RoutesName.addLoadActivity, arguments: <dynamic>[date, '2', data]),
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
    );

  }

}