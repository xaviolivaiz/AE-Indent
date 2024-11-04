import 'package:ae_indent/src/res/colors/app_colors.dart';
import 'package:ae_indent/src/res/components/appbar_widgets.dart';
import 'package:ae_indent/src/utils/routes/routes_name.dart';
import 'package:ae_indent/src/utils/utils.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:google_fonts/google_fonts.dart';

class SalesOutletDetail extends StatefulWidget {

  final String date;
  final String shift;
  final String outletName;

  const SalesOutletDetail({super.key, required this.date, required this.shift, required this.outletName});

  @override
  State<SalesOutletDetail> createState() => _SalesOutletDetailState();
}

class _SalesOutletDetailState extends State<SalesOutletDetail> {

  final AppbarWidgets _appbarWidgets = AppbarWidgets();

  @override
  Widget build(BuildContext context) {

    final double screenHeight = Utils.getActivityScreenHeight(context);
    final double screenWidth = Utils.getActivityScreenWidth(context);

    return PopScope(
      onPopInvoked: (bool val)=> Navigator.pushNamed(context, RoutesName.homeActivity),
      child: Scaffold(
          backgroundColor: AppColors.whiteColor,
          appBar: AppBar(
              leading: _appbarWidgets.leadingBackButton(
                  onPressed: ()=> Navigator.pushNamed(context, RoutesName.homeActivity)
              ),
              forceMaterialTransparency: true
          ),
          body: SingleChildScrollView(
              child: Padding(
                  padding: EdgeInsets.symmetric(
                      vertical: screenHeight * 0.01,
                      horizontal: screenWidth * 0.05
                  ),
                  child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        SizedBox(
                            height: screenHeight * 0.03
                        ),
                        ListTile(
                            tileColor: AppColors.whiteColor,
                            title: Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: <Widget>[
                                  Text(
                                      'Milk Factory',
                                      style: GoogleFonts.inter(
                                          fontSize: 12.sp,
                                          fontWeight: FontWeight.w400,
                                          color: AppColors.blackColor
                                      )
                                  ),
                                  Text(
                                      '#12345',
                                      style: GoogleFonts.inter(
                                          fontSize: 12.sp,
                                          fontWeight: FontWeight.w400,
                                          color: AppColors.blackColor.withOpacity(0.6)
                                      )
                                  )
                                ]
                            ),
                            subtitle: Row(
                                children: <Widget>[
                                  SvgPicture.asset(
                                      'assets/images/location_navigator.svg'
                                  ),
                                  Text(
                                      'Coimbatore',
                                      style: GoogleFonts.inter(
                                          fontSize: 11.sp,
                                          fontWeight: FontWeight.w400,
                                          color: AppColors.primaryColor
                                      )
                                  )
                                ]
                            )
                        ),
                        Padding(
                            padding: EdgeInsets.symmetric(
                                vertical: screenHeight * 0.015
                            ),
                            child: Divider(
                                color: AppColors.blackColor.withOpacity(0.2)
                            )
                        ),
                        Text(
                            'Add Products',
                            style: GoogleFonts.inter(
                                fontSize: 12.sp,
                                fontWeight: FontWeight.w500,
                                color: AppColors.blackColor
                            )
                        ),
                        ListView.builder(
                            padding: EdgeInsets.symmetric(
                                vertical: screenHeight * 0.022
                            ),
                            shrinkWrap: true,
                            physics: const NeverScrollableScrollPhysics(),
                            itemCount: 5,
                            itemBuilder: (BuildContext context, int index){

                              return Padding(
                                padding: EdgeInsets.symmetric(
                                    vertical: screenHeight * 0.013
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
                                        '₹210',
                                        style: GoogleFonts.inter(
                                            fontSize: 14.sp,
                                            fontWeight: FontWeight.w700,
                                            color: AppColors.primaryColor
                                        )
                                    ),
                                    trailing: Container(
                                        alignment: Alignment.center,
                                        decoration: BoxDecoration(
                                            color: AppColors.greenColor,
                                            borderRadius: BorderRadius.circular(8)
                                        ),
                                        width: screenWidth * 0.13,
                                        height: screenHeight * 0.045,
                                        child: Text(
                                            'Qty 3',
                                            style: GoogleFonts.inter(
                                                fontSize: 11.sp,
                                                fontWeight: FontWeight.w500,
                                                color: AppColors.whiteColor
                                            )
                                        )
                                    )
                                )
                              );

                            }
                        )
                      ]
                  )
              )
          ),
        bottomNavigationBar: BottomAppBar(
          height: screenHeight * 0.13,
          padding: EdgeInsets.symmetric(
            vertical: screenHeight * 0.033,
            horizontal: screenWidth * 0.045
          ),
          color: AppColors.whiteColor,
          shadowColor: AppColors.whiteColor,
          elevation: 0,
          child: Container(
            decoration: BoxDecoration(
              color: AppColors.primaryColor,
              borderRadius: BorderRadius.circular(11)
            ),
            height: double.infinity,
            width: double.infinity,
              padding: EdgeInsets.symmetric(
                  horizontal: screenWidth * 0.022
              ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: <Widget>[
                Text(
                    'Total',
                    style: GoogleFonts.inter(
                        fontSize: 16.sp,
                        fontWeight: FontWeight.w500,
                        color: AppColors.whiteColor
                    )
                ),
                Text(
                    '₹440',
                    style: GoogleFonts.inter(
                        fontSize: 16.sp,
                        fontWeight: FontWeight.w600,
                        color: AppColors.whiteColor
                    )
                )
              ]
            )
          )
        )
      )
    );

  }

}