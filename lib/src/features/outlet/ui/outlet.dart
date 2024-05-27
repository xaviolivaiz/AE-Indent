import 'package:ae_indent/src/features/inventory/ui/inventory_layout.dart';
import 'package:ae_indent/src/utils/utils.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class Outlet extends StatefulWidget {
  const Outlet({super.key});

  @override
  State<Outlet> createState() => _OutletState();
}

class _OutletState extends State<Outlet> {

  @override
  Widget build(BuildContext context) {

    final double screenHeight = Utils.getActivityScreenHeight(context);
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
              children: <Widget>[
                Text(
                  'Billing & Outlet',
                  style: TextStyle(
                    fontSize: 16.sp
                  )
                )
              ]
          )
        )
    );

  }

}