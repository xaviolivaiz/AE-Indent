import 'package:ae_indent/src/res/colors/app_colors.dart';
import 'package:ae_indent/src/utils/routes/routes_name.dart';
import 'package:ae_indent/src/utils/utils.dart';
import 'package:flutter/material.dart';
import 'package:flutter_image_slideshow/flutter_image_slideshow.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

class InventoryLayout extends StatelessWidget {

  final Widget child;

  const InventoryLayout({super.key, required this.child});

  @override
  Widget build(BuildContext context) {

    final double screenHeight = Utils.getActivityScreenHeight(context);
    final double screenWidth = Utils.getActivityScreenWidth(context);
    ScreenUtil.init(context);

    return Scaffold(
        backgroundColor: AppColors.whiteColor,
        body: Padding(
            padding: EdgeInsets.only(
                top: screenHeight * 0.022
            ),
            child: SingleChildScrollView(
              child: Column(
                  children: <Widget>[
                    Container(
                      height: screenHeight * 0.35,
                      color: AppColors.inventoryBgColor,
                      padding: EdgeInsets.only(
                        bottom: screenHeight * 0.05
                      ),
                      child: ImageSlideshow(
                          height: screenHeight * 0.3,
                          autoPlayInterval: 5000,
                          isLoop: true,
                          indicatorBackgroundColor: AppColors.indicatorBgColor,
                          indicatorColor: AppColors.currentIndicatorColor,
                          children: <Image>[
                            Image.asset(
                                'assets/images/milk-group-1.png',
                                filterQuality: FilterQuality.high,
                                fit: BoxFit.cover
                            ),
                            Image.asset(
                                'assets/images/milk-group-2.png',
                                filterQuality: FilterQuality.high,
                                fit: BoxFit.contain
                            ),
                            Image.asset(
                                'assets/images/milk-group-3.png',
                                filterQuality: FilterQuality.high,
                                fit: BoxFit.scaleDown
                            )
                          ]
                      )
                    ),
                    Container(
                      width: double.infinity,
                      decoration: const BoxDecoration(
                          color: AppColors.whiteColor,
                        borderRadius: BorderRadius.vertical(
                          top: Radius.circular(28)
                        )
                      ),
                      padding: EdgeInsets.symmetric(
                        vertical: screenHeight * 0.03
                      ),
                      child: Column(
                        children: <Widget>[
                          Padding(
                            padding: EdgeInsets.symmetric(
                                horizontal: screenWidth * 0.033
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: <Widget>[
                                InkWell(
                                  onTap:()=> Navigator.pushNamed(context, RoutesName.inventoryHomeActivity),
                                  child: Text(
                                    'Home',
                                    style: TextStyle(
                                      color: AppColors.blueTextColor,
                                      fontSize: 14.sp
                                    )
                                  )
                                ),
                                InkWell(
                                  onTap:()=> Navigator.pushNamed(context, RoutesName.inventoryHomeActivity),
                                  child: Row(
                                    children: <Widget>[
                                      SvgPicture.asset(
                                        'assets/images/arrow.svg'
                                      ),
                                      SizedBox(
                                        width: screenWidth * 0.01
                                      ),
                                      Text(
                                          'Back',
                                          style: TextStyle(
                                              color: AppColors.blueTextColor,
                                            fontSize: 14.sp
                                          )
                                      )
                                    ]
                                  )
                                )
                              ]
                            )
                          ),
                          child
                        ]
                      )
                    )
                  ]
              ),
            )
        )
    );

  }

}