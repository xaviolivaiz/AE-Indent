import 'package:ae_indent/src/res/colors/app_colors.dart';
import 'package:ae_indent/src/res/components/appbar_widgets.dart';
import 'package:ae_indent/src/utils/routes/routes_name.dart';
import 'package:ae_indent/src/utils/utils.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

class RemainingProducts extends StatefulWidget {
  const RemainingProducts({super.key});

  @override
  State<RemainingProducts> createState() => _RemainingProductsState();
}

class _RemainingProductsState extends State<RemainingProducts> {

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
              onPressed: ()=> Navigator.pushNamed(context, RoutesName.remainingProductShiftActivity)
          ),
          title: _appbarWidgets.appbarTitle(
              title: 'Remaining Product'
          ),
          centerTitle: true,
          forceMaterialTransparency: true
      ),
      body: ListView.builder(
        itemCount: 2,
          padding: EdgeInsets.symmetric(
            vertical: screenHeight * 0.013,
            horizontal: screenWidth * 0.05
          ),
          itemBuilder: (BuildContext context, int index){

            return Padding(
              padding: EdgeInsets.symmetric(
                vertical: screenHeight * 0.018
              ),
              child: ListTile(
                  tileColor: AppColors.productTileColor,
                  leading: Container(
                      width: screenWidth * 0.13,
                      height: double.infinity,
                      padding: EdgeInsets.symmetric(
                          vertical: screenHeight * 0.01
                      ),
                      decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(18),
                          color: AppColors.productImageBgColor
                      ),
                      child: Image.asset(
                          'assets/images/milk-1.png'
                      )
                  ),
                  title: Text(
                      'Milk',
                      style: GoogleFonts.inter(
                          fontSize: 12.sp,
                          fontWeight: FontWeight.w400,
                          color: AppColors.blackColor
                      )
                  ),
                  subtitle: Text(
                      'Qty 30',
                      style: GoogleFonts.inter(
                          fontSize: 14.sp,
                          fontWeight: FontWeight.w700,
                          color: AppColors.primaryColor
                      )
                  ),
                  trailing: Container(
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                          color: AppColors.primaryColor,
                          borderRadius: BorderRadius.circular(8)
                      ),
                      width: screenWidth * 0.25,
                      height: screenHeight * 0.04,
                      child: Text(
                          'Remaining 4',
                          style: GoogleFonts.inter(
                              fontSize: 11.sp,
                              fontWeight: FontWeight.w500,
                              color: AppColors.whiteColor
                          )
                      )
                  )
              ),
            );

          }
      )
    );

  }

}