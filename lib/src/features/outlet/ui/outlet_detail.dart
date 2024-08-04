import 'package:ae_indent/src/res/colors/app_colors.dart';
import 'package:ae_indent/src/res/components/appbar_widgets.dart';
import 'package:ae_indent/src/res/components/loading_button.dart';
import 'package:ae_indent/src/utils/routes/routes_name.dart';
import 'package:ae_indent/src/utils/utils.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:google_fonts/google_fonts.dart';

class OutletDetail extends StatefulWidget {
  const OutletDetail({super.key});

  @override
  State<OutletDetail> createState() => _OutletDetailState();
}

class _OutletDetailState extends State<OutletDetail> {

  final AppbarWidgets _appbarWidgets = AppbarWidgets();

  @override
  Widget build(BuildContext context) {

    final double screenHeight = Utils.getActivityScreenHeight(context);
    final double screenWidth = Utils.getActivityScreenWidth(context);
    ScreenUtil.init(context);

    return Scaffold(
      appBar: AppBar(
          leading: _appbarWidgets.leadingBackButton(
              onPressed: ()=> Navigator.pushNamed(context, RoutesName.outletActivity)
          ),
          centerTitle: true,
          forceMaterialTransparency: true
      ),
      body: Padding(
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
            Text(
                'Milk Factory',
                style: GoogleFonts.inter(
                    fontSize: 26.sp,
                    fontWeight: FontWeight.w700,
                    color: AppColors.primaryColor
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
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: <Widget>[
                Text(
                    'Store ID',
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
                        color: AppColors.blackColor
                    )
                )
              ]
            ),
            SizedBox(
                height: screenHeight * 0.03
            ),
            Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: <Widget>[
                  Text(
                      'Location',
                      style: GoogleFonts.inter(
                          fontSize: 12.sp,
                          fontWeight: FontWeight.w400,
                          color: AppColors.blackColor
                      )
                  ),
                  Row(
                    children: <Widget>[
                      SvgPicture.asset(
                          'assets/images/location_navigator.svg',
                        colorFilter: const ColorFilter.mode(AppColors.blackColor, BlendMode.srcIn),
                      ),
                      Text(
                          'Coimbatore',
                          style: GoogleFonts.inter(
                              fontSize: 12.sp,
                              fontWeight: FontWeight.w400,
                              color: AppColors.blackColor
                          )
                      )
                    ],
                  )
                ]
            ),
            SizedBox(
                height: screenHeight * 0.03
            ),
            Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: <Widget>[
                  Text(
                      'Phone Number',
                      style: GoogleFonts.inter(
                          fontSize: 12.sp,
                          fontWeight: FontWeight.w400,
                          color: AppColors.blackColor
                      )
                  ),
                  Text(
                      '+91 235 8579 125',
                      style: GoogleFonts.inter(
                          fontSize: 12.sp,
                          fontWeight: FontWeight.w400,
                          color: AppColors.blackColor
                      )
                  )
                ]
            )
          ]
        )
      ),
        bottomSheet: BottomAppBar(
            color: AppColors.whiteColor,
            shadowColor: AppColors.whiteColor,
            elevation: 0,
            child: LoadingButton(
                title: 'Delete Store',
                onPressed: (){},
                btnWidth: double.infinity,
              bgColor: AppColors.deleteColor
            )
        )
    );

  }

}