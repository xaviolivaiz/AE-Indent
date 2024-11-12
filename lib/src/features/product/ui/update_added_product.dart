import 'package:ae_indent/src/res/colors/app_colors.dart';
import 'package:ae_indent/src/res/components/appbar_widgets.dart';
import 'package:ae_indent/src/utils/routes/routes_name.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

class UpdateAddedProduct extends StatefulWidget {
  const UpdateAddedProduct({super.key});

  @override
  State<UpdateAddedProduct> createState() => _UpdateAddedProductState();
}

class _UpdateAddedProductState extends State<UpdateAddedProduct> {

  final AppbarWidgets _appbarWidgets = AppbarWidgets();

  @override
  Widget build(BuildContext context) {

    return PopScope(
        onPopInvoked: (bool val)=> Navigator.pushNamed(context, RoutesName.homeActivity),
      child: Scaffold(
          backgroundColor: AppColors.whiteColor,
          appBar: AppBar(
              leading: _appbarWidgets.leadingBackButton(
                  onPressed: ()=> Navigator.pushNamed(context, RoutesName.homeActivity)
              ),
              title: _appbarWidgets.appbarTitle(
                  title: 'Product Update'
              ),
              actions: <Widget>[
                GestureDetector(
                  onTap: ()=> Navigator.pushNamed(context, RoutesName.loadShiftActivity),
                  child: Container(
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                          color: AppColors.primaryColor,
                          borderRadius: BorderRadius.circular(18)
                      ),
                      width: MediaQuery.sizeOf(context).width * 0.15,
                      height: MediaQuery.sizeOf(context).height * 0.045,
                      margin: EdgeInsets.only(
                          right: MediaQuery.sizeOf(context).width * 0.03
                      ),
                      child: Text(
                          'Edit',
                          style: GoogleFonts.inter(
                              fontSize: 14.sp,
                              fontWeight: FontWeight.w400,
                              color: AppColors.whiteColor
                          )
                      )
                  )
                )
              ],
              centerTitle: true,
              forceMaterialTransparency: true
          ),
          body: SingleChildScrollView(
              child: Padding(
                  padding: EdgeInsets.symmetric(
                      vertical: MediaQuery.sizeOf(context).height * 0.01,
                      horizontal: MediaQuery.sizeOf(context).width * 0.05
                  ),
                  child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        SizedBox(
                            height: MediaQuery.sizeOf(context).height * 0.03
                        ),
                        Text(
                            'Shift 1',
                            style: GoogleFonts.inter(
                                fontSize: 26.sp,
                                fontWeight: FontWeight.w700,
                                color: AppColors.primaryColor
                            )
                        ),
                        Padding(
                            padding: EdgeInsets.symmetric(
                                vertical: MediaQuery.sizeOf(context).height * 0.015
                            ),
                            child: Divider(
                                color: AppColors.blackColor.withOpacity(0.2)
                            )
                        ),
                        ListTile(
                            onTap: ()=> Navigator.pushNamed(context, RoutesName.addLoadActivity),
                            tileColor: AppColors.whiteColor,
                            title: Text(
                                'Add Products',
                                style: GoogleFonts.inter(
                                    color: AppColors.blackColor,
                                    fontWeight: FontWeight.w400,
                                    fontSize: 13.sp
                                )
                            ),
                            trailing: const Icon(
                                Icons.arrow_forward_ios,
                                color: AppColors.blackColor
                            )
                        ),
                        ListTile(
                            onTap: ()=> Navigator.pushNamed(context, RoutesName.outletDetailActivity),
                            tileColor: AppColors.productTileColor,
                            leading: Container(
                                width: MediaQuery.sizeOf(context).width * 0.13,
                                height: double.infinity,
                                padding: EdgeInsets.symmetric(
                                    vertical: MediaQuery.sizeOf(context).height * 0.01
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
                                width: MediaQuery.sizeOf(context).width * 0.13,
                                height: MediaQuery.sizeOf(context).height * 0.045,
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
                      ]
                  )
              )
          )
      )
    );

  }

}