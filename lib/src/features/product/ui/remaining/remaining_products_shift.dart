import 'package:ae_indent/src/res/colors/app_colors.dart';
import 'package:ae_indent/src/res/components/appbar_widgets.dart';
import 'package:ae_indent/src/utils/routes/routes_name.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

class RemainingProductsShift extends StatefulWidget {

  final String date;
  final String empId;

  const RemainingProductsShift({super.key, required this.date, required this.empId});

  @override
  State<RemainingProductsShift> createState() => _RemainingProductsShiftState();
}

class _RemainingProductsShiftState extends State<RemainingProductsShift> {

  final AppbarWidgets _appbarWidgets = AppbarWidgets();

  @override
  Widget build(BuildContext context) {

    return PopScope(
        canPop: false,
      onPopInvoked: (bool val)=> Navigator.pushNamed(context, RoutesName.remainingProductDateActivity, arguments: widget.empId),
      child: Scaffold(
          backgroundColor: AppColors.whiteColor,
          appBar: AppBar(
              leading: _appbarWidgets.leadingBackButton(
                  onPressed: ()=> Navigator.pushNamed(context, RoutesName.remainingProductDateActivity, arguments: widget.empId)
              ),
              title: _appbarWidgets.appbarTitle(
                  title: 'Remaining Product'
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
                    onTap: ()=> Navigator.pushNamed(context, RoutesName.remainingProductActivity, arguments: <String>[widget.date, '1', widget.empId]),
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
                    onTap: ()=> Navigator.pushNamed(context, RoutesName.remainingProductActivity, arguments: <String>[widget.date, '2', widget.empId]),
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