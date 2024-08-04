import 'package:ae_indent/src/res/colors/app_colors.dart';
import 'package:ae_indent/src/res/components/appbar_widgets.dart';
import 'package:ae_indent/src/res/components/loading_button.dart';
import 'package:ae_indent/src/utils/routes/routes_name.dart';
import 'package:ae_indent/src/utils/utils.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

class UpdateAddProduct extends StatefulWidget {
  const UpdateAddProduct({super.key});

  @override
  State<UpdateAddProduct> createState() => _UpdateAddProductState();
}

class _UpdateAddProductState extends State<UpdateAddProduct> {

  final AppbarWidgets _appbarWidgets = AppbarWidgets();
  final String _selectedFormat = 'L';
  final List<String> _ddLists = <String>['L', 'Gm'];

  @override
  Widget build(BuildContext context) {

    final double screenHeight = Utils.getActivityScreenHeight(context);
    final double screenWidth = Utils.getActivityScreenWidth(context);
    ScreenUtil.init(context);

    return Scaffold(
      backgroundColor: AppColors.whiteColor,
      appBar: AppBar(
          leading: _appbarWidgets.leadingBackButton(
              onPressed: ()=> Navigator.pushNamed(context, RoutesName.updateProductShiftActivity)
          ),
          title: _appbarWidgets.appbarTitle(
              title: 'Product Update'
          ),
          centerTitle: true,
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
                            onTap: ()=> Navigator.pushNamed(context, RoutesName.outletDetailActivity),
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
                                'Milk Factory',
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
                            decoration: BoxDecoration(
                                color: AppColors.primaryColor,
                                borderRadius: BorderRadius.circular(8)
                            ),
                            child: DropdownButton<String>(
                                underline: const SizedBox(),
                                value: _selectedFormat,
                                isDense: true,
                                icon: const Icon(
                                    Icons.keyboard_arrow_down,
                                  color: AppColors.whiteColor
                                ),
                                style: GoogleFonts.inter(
                                    fontWeight: FontWeight.w500,
                                    fontSize: 11.84.sp,
                                    color: AppColors.whiteColor
                                ),
                                alignment: Alignment.center,
                                hint: Text(
                                    'Qty',
                                    style: GoogleFonts.inter(
                                        fontWeight: FontWeight.w500,
                                        fontSize: 11.84.sp,
                                        color: AppColors.whiteColor
                                    )
                                ),
                                items: _ddLists.map<DropdownMenuItem<String>>((String val){

                                  return DropdownMenuItem<String>(
                                      value: val,
                                      child: Text(
                                          val
                                      )
                                  );

                                }).toList(),
                                onChanged: (String? value) {}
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
        bottomSheet: BottomAppBar(
            color: AppColors.whiteColor,
            shadowColor: AppColors.whiteColor,
            elevation: 0,
            child: LoadingButton(
                title: 'Update',
                onPressed: ()=> Navigator.pushNamed(context, RoutesName.updateOutletProductActivity),
                btnWidth: double.infinity
            )
        )
    );

  }

}