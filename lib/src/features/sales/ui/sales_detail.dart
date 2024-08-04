import 'package:ae_indent/src/res/colors/app_colors.dart';
import 'package:ae_indent/src/res/components/appbar_widgets.dart';
import 'package:ae_indent/src/res/components/loading_button.dart';
import 'package:ae_indent/src/utils/routes/routes_name.dart';
import 'package:ae_indent/src/utils/utils.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:google_fonts/google_fonts.dart';

class SalesDetail extends StatefulWidget {
  const SalesDetail({super.key});

  @override
  State<SalesDetail> createState() => _SalesDetailState();
}

class _SalesDetailState extends State<SalesDetail> {

  final AppbarWidgets _appbarWidgets = AppbarWidgets();
  final String _selectedFormat = 'L';
  final List<String> _ddLists = <String>['L', 'Gm'];
  final FocusNode _cashFocus = FocusNode();
  final TextEditingController _cash = TextEditingController();

  @override
  void dispose() {

    super.dispose();
    _cashFocus.dispose();
    _cash.dispose();

  }

  @override
  Widget build(BuildContext context) {

    final double screenHeight = Utils.getActivityScreenHeight(context);
    final double screenWidth = Utils.getActivityScreenWidth(context);
    ScreenUtil.init(context);
    const OutlineInputBorder outlinedBorder =  OutlineInputBorder(
        borderRadius: BorderRadius.all(
            Radius.circular(8)
        ),
        borderSide: BorderSide(
            color: AppColors.outlineBorderColor,
            width: 1.3
        )
    );

    return Scaffold(
        backgroundColor: AppColors.whiteColor,
        appBar: AppBar(
            leading: _appbarWidgets.leadingBackButton(
                onPressed: ()=> Navigator.pushNamed(context, RoutesName.salesActivity)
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
          height: screenHeight * 0.25,
            color: AppColors.whiteColor,
            shadowColor: AppColors.whiteColor,
            elevation: 0,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: <Widget>[
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: <Widget>[
                    Text(
                      'Total',
                      style: GoogleFonts.inter(
                        fontWeight: FontWeight.w500,
                        fontSize: 16.sp,
                        color: AppColors.blackColor
                      )
                    ),
                    Text(
                        '₹440',
                        style: GoogleFonts.inter(
                            fontWeight: FontWeight.w500,
                            fontSize: 16.sp,
                            color: AppColors.blackColor
                        )
                    )
                  ]
                ),
                Container(
                    alignment: Alignment.center,
                    height: screenHeight * 0.05,
                    child: TextFormField(
                        focusNode: _cashFocus,
                        keyboardType: TextInputType.text,
                        controller: _cash,
                        textInputAction: TextInputAction.done,
                        decoration: InputDecoration(
                          fillColor: AppColors.productTileColor,
                            filled: true,
                            hintText: 'Cash Received',
                            hintStyle: GoogleFonts.inter(
                                color: AppColors.blackColor.withOpacity(0.2),
                                fontWeight: FontWeight.w400,
                                fontSize: 12.sp
                            ),
                            border: outlinedBorder,
                            enabledBorder: outlinedBorder,
                            focusedBorder: outlinedBorder
                        )
                    )
                ),
                LoadingButton(
                    title: 'Update Payment',
                    onPressed: ()=> Navigator.pushNamed(context, RoutesName.updateSalesResponseActivity),
                    btnWidth: double.infinity,
                  btnHeight: screenHeight * 0.066
                )
              ]
            )
        )
    );

  }
}
