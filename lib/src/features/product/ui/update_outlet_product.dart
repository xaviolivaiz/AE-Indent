import 'package:ae_indent/src/res/colors/app_colors.dart';
import 'package:ae_indent/src/res/components/appbar_widgets.dart';
import 'package:ae_indent/src/res/components/auth/form_validation.dart';
import 'package:ae_indent/src/res/components/loading_button.dart';
import 'package:ae_indent/src/utils/routes/routes_name.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:google_fonts/google_fonts.dart';

class UpdateOutletProduct extends StatefulWidget {

  final String empId;

  const UpdateOutletProduct({super.key, required this.empId});

  @override
  State<UpdateOutletProduct> createState() => _UpdateOutletProductState();
}

class _UpdateOutletProductState extends State<UpdateOutletProduct> {

  final AppbarWidgets _appbarWidgets = AppbarWidgets();
  final String _selectedFormat = 'L';
  final List<String> _ddLists = <String>['L', 'Gm'];
  final FocusNode _passwordFocus = FocusNode();
  final TextEditingController _password = TextEditingController();
  
  @override
  void dispose() {
   
    super.dispose();
    _passwordFocus.dispose();
    _password.dispose();
    
  }

  @override
  Widget build(BuildContext context) {

    return PopScope(
        canPop: false,
        onPopInvoked: (bool val)=> Navigator.pushNamed(context, RoutesName.loadDateActivity, arguments: widget.empId),
      child: Scaffold(
        backgroundColor: AppColors.whiteColor,
        appBar: AppBar(
            leading: _appbarWidgets.leadingBackButton(
                onPressed: ()=> Navigator.pushNamed(context, RoutesName.loadDateActivity, arguments: widget.empId)
            ),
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
                    ListTile(
                        onTap: ()=> Navigator.pushNamed(context, RoutesName.outletDetailActivity),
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
                            vertical: MediaQuery.sizeOf(context).height * 0.015
                        ),
                        child: Divider(
                            color: AppColors.blackColor.withOpacity(0.2)
                        )
                    ),
                    ListTile(
                        onTap: ()=> Navigator.pushNamed(context, RoutesName.addLoadActivity, arguments: widget.empId),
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
                  onPressed: (){

                    showAdaptiveDialog(
                        context: context,
                        builder: (BuildContext context){

                          return Dialog(
                            shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(18)
                            ),
                            child: Container(
                              height: MediaQuery.sizeOf(context).height / 4,
                              decoration: BoxDecoration(
                                color: AppColors.whiteColor,
                                borderRadius: BorderRadius.circular(18)
                              ),
                              width: MediaQuery.sizeOf(context).width / 1.2,
                              padding: EdgeInsets.symmetric(
                                horizontal: MediaQuery.sizeOf(context).width * 0.03
                              ),
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                                children: <Widget>[
                                  SizedBox(
                                      height: MediaQuery.sizeOf(context).height * 0.066,
                                      child: TextFormField(
                                          focusNode: _passwordFocus,
                                          controller: _password,
                                          keyboardType: TextInputType.text,
                                          textInputAction: TextInputAction.done,
                                          inputFormatters: <TextInputFormatter>[
                                            FormValidation.ignoreDots
                                          ],
                                          decoration: InputDecoration(
                                            filled: true,
                                            fillColor: AppColors.outletBgColor,
                                              hintText: 'Enter your password',
                                              hintStyle: GoogleFonts.inter(
                                                  color: AppColors.blackColor.withOpacity(0.5),
                                                  fontWeight: FontWeight.w400,
                                                  fontSize: 12.sp
                                              ),
                                              border: OutlineInputBorder(
                                                  borderRadius: const BorderRadius.all(
                                                      Radius.circular(8)
                                                  ),
                                                  borderSide: BorderSide(
                                                      color: AppColors.blackColor.withOpacity(0.2),
                                                      width: 1.3
                                                  )
                                              ),
                                              enabledBorder: OutlineInputBorder(
                                                  borderRadius: const BorderRadius.all(
                                                      Radius.circular(8)
                                                  ),
                                                  borderSide: BorderSide(
                                                      color: AppColors.blackColor.withOpacity(0.2),
                                                      width: 1.3
                                                  )
                                              ),
                                              focusedBorder: OutlineInputBorder(
                                                  borderRadius: const BorderRadius.all(
                                                      Radius.circular(8)
                                                  ),
                                                  borderSide: BorderSide(
                                                      color: AppColors.blackColor.withOpacity(0.2),
                                                      width: 1.3
                                                  )
                                              )
                                          )
                                      )
                                  ),
                                  LoadingButton(
                                      title: 'Update',
                                      onPressed: ()=> Navigator.pushNamed(context, RoutesName.updateProductResponseActivity),
                                      btnWidth: double.infinity,
                                    btnHeight: MediaQuery.sizeOf(context).height * 0.07
                                  )
                                ]
                              )
                            )
                          );

                        }
                    );

                  },
                  btnWidth: double.infinity
              )
          )
      )
    );

  }

}