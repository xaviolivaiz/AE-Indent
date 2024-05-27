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
        child: Container(
          height: screenHeight / 2,
          width: double.infinity,
          decoration: const BoxDecoration(
            image: DecorationImage(
              filterQuality: FilterQuality.high,
                image: AssetImage(
                    'assets/images/app_logo_bg.png'
                )
            )
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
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
                 height: screenHeight * 0.05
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
                        value: 'products',
                        child: Center(
                            child: Text(
                              'Remaining Product'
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
                  // Handle the selected option
                  switch (value) {
                    case 'option1':
                    // Perform delete operation
                      break;
                    case 'option2':
                    // Perform edit operation
                      break;
                    case 'option3':
                    // Perform share operation
                      break;
                  }
                }
              )
            ]
          )
        )
    );

  }

}