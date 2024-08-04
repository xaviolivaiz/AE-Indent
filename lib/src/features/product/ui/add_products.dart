import 'package:ae_indent/src/res/colors/app_colors.dart';
import 'package:ae_indent/src/res/components/appbar_widgets.dart';
import 'package:ae_indent/src/res/components/auth/auth_widgets.dart';
import 'package:ae_indent/src/res/components/loading_button.dart';
import 'package:ae_indent/src/utils/routes/routes_name.dart';
import 'package:ae_indent/src/utils/utils.dart';
import 'package:animated_toggle_switch/animated_toggle_switch.dart';
import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';

class AddProducts extends StatefulWidget {
  const AddProducts({super.key});

  @override
  State<AddProducts> createState() => _AddProductsState();
}

class _AddProductsState extends State<AddProducts> {

  final AppbarWidgets _appbarWidgets = AppbarWidgets();
  final TextEditingController _productName = TextEditingController();
  final TextEditingController _price = TextEditingController();
  final FocusNode _productNameFocus = FocusNode();
  final FocusNode _priceFocus = FocusNode();
  final FocusNode _detailFocus = FocusNode();
  String _firstSwitchValue = 'Kg';
  final String _selectedFormat = 'L';
  final List<String> _ddLists = <String>['L', 'Gm'];

  @override
  void dispose() {

    super.dispose();
    _productName.dispose();
    _price.dispose();
    _productNameFocus.dispose();
    _priceFocus.dispose();
    _detailFocus.dispose();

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
      appBar: AppBar(
          leading: _appbarWidgets.leadingBackButton(
              onPressed: ()=> Navigator.pushNamed(context, RoutesName.productsActivity)
          ),
          title: _appbarWidgets.appbarTitle(
              title: 'Add Product'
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
                  height: screenHeight * 0.015
              ),
              AuthWidgets.fullWidthTextField(
                  context: context,
                  textColor: AppColors.blackColor,
                  textWeight: FontWeight.w500,
                  label: 'Product Name',
                  height: screenHeight * 0.15,
                  child: SizedBox(
                      height: screenHeight * 0.066,
                      child: TextFormField(
                          focusNode: _productNameFocus,
                          keyboardType: TextInputType.text,
                          controller: _productName,
                          textInputAction: TextInputAction.next,
                          decoration: InputDecoration(
                              hintText: 'Enter Here',
                              hintStyle: GoogleFonts.inter(
                                  color: AppColors.blackColor.withOpacity(0.5),
                                  fontWeight: FontWeight.w400,
                                  fontSize: 12.sp
                              ),
                              border: outlinedBorder,
                              enabledBorder: outlinedBorder,
                              focusedBorder: outlinedBorder
                          ),
                          // onChanged: (String val) => val.isEmpty ? value.setIsMobileLoginEmpty(true) : value.setIsMobileLoginEmpty(false),
                          onFieldSubmitted: (String val){

                            Utils.fieldFocusChange(
                                context: context,
                                currentFocus: _productNameFocus,
                                nextFocus: _priceFocus
                            );

                          }
                      )
                  )
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: <Widget>[
                  Column(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        Padding(
                            padding: EdgeInsets.symmetric(
                                vertical: screenHeight * 0.025
                            ),
                            child: Text(
                                'Price',
                                style: GoogleFonts.inter(
                                    color: AppColors.blackColor,
                                    fontWeight: FontWeight.w500,
                                    fontSize: 12.sp
                                )
                            )
                        ),
                        SizedBox(
                            height: screenHeight * 0.066,
                            width: screenWidth / 2.5,
                            child: TextFormField(
                                focusNode: _priceFocus,
                                keyboardType: TextInputType.number,
                                controller: _price,
                                textInputAction: TextInputAction.next,
                                decoration: InputDecoration(
                                    hintText: 'Enter Here',
                                    hintStyle: GoogleFonts.inter(
                                        color: AppColors.blackColor.withOpacity(0.5),
                                        fontWeight: FontWeight.w400,
                                        fontSize: 12.sp
                                    ),
                                    border: outlinedBorder,
                                    enabledBorder: outlinedBorder,
                                    focusedBorder: outlinedBorder
                                ),
                                // onChanged: (String val) => val.isEmpty ? value.setIsMobileLoginEmpty(true) : value.setIsMobileLoginEmpty(false),
                                onFieldSubmitted: (String val){

                                  Utils.fieldFocusChange(
                                      context: context,
                                      currentFocus: _productNameFocus,
                                      nextFocus: _priceFocus
                                  );

                                }
                            )
                        )
                      ]
                  ),
                  Column(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        Container(
                            width: screenWidth / 2.5,
                            padding: EdgeInsets.symmetric(
                                vertical: screenHeight * 0.02
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: <Widget>[
                                Text(
                                    'Details',
                                    style: GoogleFonts.inter(
                                        color: AppColors.blackColor,
                                        fontWeight: FontWeight.w500,
                                        fontSize: 12.sp
                                    )
                                ),
                                AnimatedToggleSwitch<String>.size(
                                    borderWidth: 1,
                                    indicatorSize: Size.fromWidth(screenWidth * 0.08),
                                    height: screenHeight * 0.033,
                                    current: _firstSwitchValue,
                                    style: const ToggleStyle(
                                        borderColor: AppColors.whiteColor,
                                        indicatorColor: AppColors.primaryColor,
                                        backgroundColor: AppColors.activeToggleColor
                                    ),
                                    customIconBuilder: (BuildContext context, StyledToggleProperties<String> local, GlobalToggleProperties<String> global){

                                      return Container(
                                          padding: EdgeInsets.symmetric(
                                              horizontal: screenWidth * 0.01
                                          ),
                                          child: Text(
                                              local.value,
                                              style: GoogleFonts.inter(
                                                  fontSize: local.index == global.currentIndex ? 9.sp : 11.sp,
                                                  fontWeight: FontWeight.w400,
                                                  color: local.index == global.currentIndex ? AppColors.whiteColor : AppColors.blackColor
                                              )
                                          )
                                      );

                                    },
                                    values: const <String>['Kg','ML'],
                                    onChanged: (String val){

                                      setState(() {

                                        _firstSwitchValue = val;

                                      });

                                    }
                                )
                              ]
                            )
                        ),
                        Container(
                            decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(8),
                              border: Border.all(
                                  color: AppColors.outlineBorderColor,
                                  width: 1.3
                              )
                            ),
                            alignment: Alignment.centerLeft,
                            padding: EdgeInsets.symmetric(
                              horizontal: screenWidth * 0.03
                            ),
                            height: screenHeight * 0.066,
                            width: screenWidth / 2.5,
                            child: DropdownButton<String>(
                                underline: const SizedBox(),
                                value: _selectedFormat,
                                isDense: true,
                                isExpanded: true,
                                icon: const Icon(
                                    Icons.keyboard_arrow_down,
                                    color: AppColors.blackColor
                                ),
                                style: GoogleFonts.inter(
                                    fontWeight: FontWeight.w500,
                                    fontSize: 11.84.sp,
                                    color: AppColors.blackColor.withOpacity(0.5)
                                ),
                                alignment: Alignment.center,
                                hint: Text(
                                    'Qty',
                                    style: GoogleFonts.inter(
                                        fontWeight: FontWeight.w500,
                                        fontSize: 11.84.sp,
                                        color: AppColors.blackColor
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
                      ]
                  )
                ]
              ),
              SizedBox(
                  height: screenHeight * 0.033
              ),
              DottedBorder(
                color: AppColors.dottedBorderColor,
                  borderType: BorderType.RRect,
                  radius: const Radius.circular(8),
                  padding: EdgeInsets.symmetric(
                      vertical: screenWidth * 0.03,
                      horizontal: screenWidth * 0.022
                  ),
                  child: Row(
                      children: <Widget>[
                        SvgPicture.asset(
                          'assets/images/upload.svg'
                        ),
                        SizedBox(
                          width: screenWidth * 0.03
                        ),
                        Text(
                            'Upload Product Picture',
                            style: GoogleFonts.inter(
                                color: AppColors.blackColor,
                                fontWeight: FontWeight.w500,
                                fontSize: 13.sp
                            )
                        )
                      ]
                  )
              )
            ]
          )
        )
      ),
      floatingActionButton: LoadingButton(
          title: 'Add Product',
          onPressed: (){},
          btnWidth: screenWidth / 1.1,
          btnHeight: screenHeight * 0.066
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat
    );

  }

}