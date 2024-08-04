import 'package:ae_indent/src/res/colors/app_colors.dart';
import 'package:ae_indent/src/res/components/appbar_widgets.dart';
import 'package:ae_indent/src/res/components/auth/auth_widgets.dart';
import 'package:ae_indent/src/res/components/loading_button.dart';
import 'package:ae_indent/src/utils/routes/routes_name.dart';
import 'package:ae_indent/src/utils/utils.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

class AddOutlet extends StatefulWidget {
  const AddOutlet({super.key});

  @override
  State<AddOutlet> createState() => _AddOutletState();
}

class _AddOutletState extends State<AddOutlet> {

  final AppbarWidgets _appbarWidgets = AppbarWidgets();
  final TextEditingController _storeName = TextEditingController();
  final TextEditingController _storeId = TextEditingController();
  final TextEditingController _location = TextEditingController();
  final TextEditingController _phone = TextEditingController();
  final FocusNode _storeNameFocus = FocusNode();
  final FocusNode _storeIdFocus = FocusNode();
  final FocusNode _locationFocus = FocusNode();
  final FocusNode _phoneFocus = FocusNode();

  @override
  void dispose() {

    super.dispose();
    _storeName.dispose();
    _storeId.dispose();
    _location.dispose();
    _phone.dispose();
    _storeNameFocus.dispose();
    _storeIdFocus.dispose();
    _locationFocus.dispose();
    _phoneFocus.dispose();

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
              onPressed: ()=> Navigator.pushNamed(context, RoutesName.outletActivity)
          ),
          title: _appbarWidgets.appbarTitle(
              title: 'Add Outlet'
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
            children: <Widget>[
              SizedBox(
                  height: screenHeight * 0.015
              ),
              AuthWidgets.fullWidthTextField(
                  context: context,
                  textColor: AppColors.blackColor,
                  textWeight: FontWeight.w500,
                  label: 'Store Name',
                  height: screenHeight * 0.15,
                  child: SizedBox(
                      height: screenHeight * 0.066,
                      child: TextFormField(
                          focusNode: _storeNameFocus,
                          keyboardType: TextInputType.text,
                          controller: _storeName,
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
                                currentFocus: _storeNameFocus,
                                nextFocus: _storeIdFocus
                            );

                          }
                      )
                  )
              ),
              AuthWidgets.fullWidthTextField(
                  context: context,
                  textColor: AppColors.blackColor,
                  textWeight: FontWeight.w500,
                  label: 'Store ID',
                  height: screenHeight * 0.15,
                  child: SizedBox(
                      height: screenHeight * 0.066,
                      child: TextFormField(
                          focusNode: _storeIdFocus,
                          keyboardType: TextInputType.text,
                          controller: _storeId,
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
                                currentFocus: _storeIdFocus,
                                nextFocus: _locationFocus
                            );

                          }
                      )
                  )
              ),
              AuthWidgets.fullWidthTextField(
                  context: context,
                  textColor: AppColors.blackColor,
                  textWeight: FontWeight.w500,
                  label: 'Location',
                  height: screenHeight * 0.15,
                  child: SizedBox(
                      height: screenHeight * 0.066,
                      child: TextFormField(
                          focusNode: _locationFocus,
                          keyboardType: TextInputType.text,
                          controller: _location,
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
                                currentFocus: _locationFocus,
                                nextFocus: _phoneFocus
                            );

                          }
                      )
                  )
              ),
              AuthWidgets.fullWidthTextField(
                  context: context,
                  textColor: AppColors.blackColor,
                  textWeight: FontWeight.w500,
                  label: 'Phone Number',
                  height: screenHeight * 0.15,
                  child: SizedBox(
                      height: screenHeight * 0.066,
                      child: TextFormField(
                          focusNode: _phoneFocus,
                          keyboardType: TextInputType.phone,
                          controller: _phone,
                          textInputAction: TextInputAction.done,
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
                          )
                      )
                  )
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
            title: 'Submit',
            onPressed: (){},
            btnWidth: double.infinity
        )
      )
    );

  }

}