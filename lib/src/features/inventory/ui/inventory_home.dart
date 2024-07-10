import 'package:ae_indent/src/features/inventory/ui/inventory_layout.dart';
import 'package:ae_indent/src/res/colors/app_colors.dart';
import 'package:ae_indent/src/utils/routes/routes_name.dart';
import 'package:ae_indent/src/utils/utils.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class InventoryHome extends StatefulWidget {

  const InventoryHome({super.key});

  @override
  State<InventoryHome> createState() => _InventoryHomeState();
}

class _InventoryHomeState extends State<InventoryHome> {

  @override
  Widget build(BuildContext context) {

    final double screenHeight = Utils.getActivityScreenHeight(context);
    final double screenWidth = Utils.getActivityScreenWidth(context);
    ScreenUtil.init(context);

    return InventoryLayout(
      isSlideShow: false,
        child: Container(
          width: double.infinity,
          alignment: Alignment.center,
          decoration: const BoxDecoration(
            image: DecorationImage(
              filterQuality: FilterQuality.high,
                image: AssetImage(
                    'assets/images/app_logo_bg.png'
                )
            )
          ),
          child: Column(
            children: <Widget>[
              SizedBox(
                  height: screenHeight * 0.1
              ),
              PopupMenuButton<String>(
                surfaceTintColor: AppColors.inventoryBgColor,
                icon: Container(
                  width: screenWidth * 0.38,
                  height: screenHeight * 0.055,
                  alignment: Alignment.center,
                  color: AppColors.currentIndicatorColor,
                  child: const Text(
                      'Sales',
                    style: TextStyle(
                      color: AppColors.whiteColor
                    )
                  )
                ),
                color: AppColors.inventoryBgColor,
                itemBuilder: (BuildContext context) {

                  return <PopupMenuEntry<String>>[
                    const PopupMenuItem<String>(
                      value: 'outlet',
                      child: Center(
                        child: Text(
                            'Billing & Outlet'
                        )
                      )
                    ),
                    const PopupMenuDivider(),
                    const PopupMenuItem<String>(
                      value: 'add_outlet',
                      child: Center(
                        child: Text(
                            'Add outlet'
                        )
                      )
                    )
                  ];
                },
                onSelected: (String value) {
                  switch (value) {
                    case 'outlet':
                      Navigator.pushNamed(context, RoutesName.outletActivity);
                      break;
                    case 'add_outlet':
                      Navigator.pushNamed(context, RoutesName.addOutletActivity);
                      break;
                  }
                }
              ),
               SizedBox(
                 height: screenHeight * 0.045
               ),
              PopupMenuButton<String>(
                color: AppColors.inventoryBgColor,
                  surfaceTintColor: AppColors.inventoryBgColor,
                icon: Container(
                    width: screenWidth * 0.38,
                    height: screenHeight * 0.055,
                    alignment: Alignment.center,
                    color: AppColors.currentIndicatorColor,
                    child: const Text(
                        'Cash',
                        style: TextStyle(
                            color: AppColors.whiteColor
                        )
                    )
                ),
                itemBuilder: (BuildContext context) {

                  return <PopupMenuEntry<String>>[
                    const PopupMenuItem<String>(
                        value: 'stocks',
                        child: Center(
                            child: Text(
                              'Stocks'
                            )
                        )
                    ),
                    const PopupMenuDivider(),
                    const PopupMenuItem<String>(
                        value: 'cash',
                        child: Center(
                            child: Text(
                                'Cash in Hand'
                            )
                        )
                    )
                  ];
                },
                onSelected: (String value) {
                  switch (value) {
                    case 'stocks':
                      Navigator.pushNamed(context, RoutesName.stocksActivity);
                      break;
                    case 'cash':
                      Navigator.pushNamed(context, RoutesName.cashInHandActivity);
                      break;
                  }
                }
              ),
              SizedBox(
                height: screenHeight * 0.1
              ),
              SizedBox(
                width: screenWidth / 1.3,
                child: Stack(
                  children: <Widget>[
                    Container(
                      height: screenHeight * 0.05,
                      color: AppColors.whiteColor
                    ),
                    Positioned(
                      child: Container(
                        color: AppColors.primaryColor,
                        height: screenHeight * 0.22,
                        width: screenWidth / 1.3,
                        child: Image.asset(
                          'assets/images/milk-group-3.png',
                          height: screenHeight * 0.1
                        )
                      )
                    )
                  ]
                )
              ),
              Container(
                decoration: const BoxDecoration(
                    color: AppColors.primaryColor,
                  borderRadius: BorderRadius.vertical(
                    bottom: Radius.circular(13)
                  )
                ),
                  height: screenHeight * 0.066,
                  width: screenWidth / 1.3,
                  alignment: Alignment.center,
                  child: InkWell(
                    onTap: ()=> Navigator.pushNamed(context, RoutesName.diaryOutletsActivity),
                    child: Container(
                      width: screenWidth * 0.22,
                        height: screenHeight * 0.045,
                        color: AppColors.inventoryBgColor,
                        alignment: Alignment.center,
                        child: Text(
                            'Daily Dairy',
                            style: TextStyle(
                                color: AppColors.blackColor,
                                fontSize: 11.sp
                            )
                        )
                    ),
                  )
              )
            ]
          )
        )
    );

  }

}