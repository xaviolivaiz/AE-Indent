import 'package:ae_indent/src/res/colors/app_colors.dart';
import 'package:ae_indent/src/res/components/appbar_widgets.dart';
import 'package:ae_indent/src/utils/routes/routes_name.dart';
import 'package:ae_indent/src/utils/utils.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

class UpdateProductShift extends StatefulWidget {

  final String date;

  const UpdateProductShift({super.key, required this.date});

  @override
  State<UpdateProductShift> createState() => _UpdateProductShiftState();
}

class _UpdateProductShiftState extends State<UpdateProductShift> {

  final AppbarWidgets _appbarWidgets = AppbarWidgets();

  @override
  Widget build(BuildContext context) {

    final double screenHeight = Utils.getActivityScreenHeight(context);
    final double screenWidth = Utils.getActivityScreenWidth(context);
    ScreenUtil.init(context);

    return Scaffold(
      backgroundColor: AppColors.whiteColor,
      appBar: AppBar(
          leading: _appbarWidgets.leadingBackButton(
              onPressed: ()=> Navigator.pushNamed(context, RoutesName.updateProductActivity)
          ),
          title: _appbarWidgets.appbarTitle(
              title: 'Product Update'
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
            onTap: ()=> Navigator.pushNamed(context, RoutesName.updateAddProductActivity, arguments: <String>[widget.date, '1']),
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
              onTap: ()=> Navigator.pushNamed(context, RoutesName.updateAddProductActivity, arguments: <String>[widget.date, '2']),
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