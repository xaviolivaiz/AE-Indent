import 'package:ae_indent/src/res/colors/app_colors.dart';
import 'package:ae_indent/src/res/components/appbar_widgets.dart';
import 'package:ae_indent/src/utils/routes/routes_name.dart';
import 'package:ae_indent/src/utils/utils.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';

class Outlet extends StatefulWidget {
  const Outlet({super.key});

  @override
  State<Outlet> createState() => _OutletState();
}

class _OutletState extends State<Outlet> {

  final AppbarWidgets _appbarWidgets = AppbarWidgets();

  @override
  Widget build(BuildContext context) {

    final double screenHeight = Utils.getActivityScreenHeight(context);
    final double screenWidth = Utils.getActivityScreenWidth(context);
    ScreenUtil.init(context);

    return Scaffold(
      appBar: AppBar(
          leading: _appbarWidgets.leadingBackButton(
              onPressed: ()=> Navigator.pushNamed(context, RoutesName.homeActivity)
          ),
          title: _appbarWidgets.appbarTitle(
              title: 'Add Outlet'
          ),
          centerTitle: true,
          forceMaterialTransparency: true
      ),
      body: ListView.builder(
        padding: EdgeInsets.symmetric(
          horizontal: screenWidth * 0.05,
            vertical: screenHeight * 0.013
        ),
        itemCount: 5,
          itemBuilder: (BuildContext context, int index){

            return Padding(
              padding: EdgeInsets.symmetric(
                vertical: screenHeight * 0.013
              ),
              child: ListTile(
                onTap: ()=> Navigator.pushNamed(context, RoutesName.outletDetailActivity),
                tileColor: AppColors.outletBgColor,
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
              )
            );

          }
      ),
        floatingActionButton: FloatingActionButton(
            elevation: 0,
            backgroundColor: Colors.transparent,
            shape: const CircleBorder(),
            onPressed: ()=> Navigator.pushNamed(context, RoutesName.addOutletActivity),
            child: SvgPicture.asset(
                'assets/images/ic_add.svg'
            )
        )
    );

  }

}