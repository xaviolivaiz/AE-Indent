import 'package:ae_indent/src/res/colors/app_colors.dart';
import 'package:ae_indent/src/res/components/auth/auth_widgets.dart';
import 'package:ae_indent/src/res/components/widgets/appbar_widgets.dart';
import 'package:ae_indent/src/utils/routes/routes_name.dart';
import 'package:ae_indent/src/utils/utils.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

class ForgetPassword extends StatefulWidget {
  const ForgetPassword({super.key});

  @override
  State<ForgetPassword> createState() => _ForgetPasswordState();
}

class _ForgetPasswordState extends State<ForgetPassword> {

  final AppbarWidgets _appbarWidgets = AppbarWidgets();
  final FocusNode _emailFocus = FocusNode();
  final TextEditingController _email = TextEditingController();

  @override
  void dispose() {

    super.dispose();
    _emailFocus.dispose();
    _email.dispose();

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
      body: Padding(
        padding: EdgeInsets.symmetric(
            vertical: screenHeight * 0.055,
            horizontal: screenWidth * 0.045
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            _appbarWidgets.leadingBackButton(
                onPressed: ()=> Navigator.pushNamed(context, RoutesName.loginActivity)
            ),
            SizedBox(
                height: screenHeight * 0.015
            ),
            Text(
                'Forget Password ?',
                style: GoogleFonts.inter(
                    fontSize: 24.sp,
                    fontWeight: FontWeight.w600,
                    color: AppColors.primaryColor
                )
            ),
            SizedBox(
                height: screenHeight * 0.007
            ),
            Text(
                'Please Enter Your Mail',
                style: GoogleFonts.inter(
                    fontSize: 12.sp,
                    fontWeight: FontWeight.w400,
                    color: AppColors.blackColor.withOpacity(0.5)
                )
            ),
            SizedBox(
                height: screenHeight * 0.03
            ),
            AuthWidgets.fullWidthTextField(
                context: context,
                label: 'E-mail',
                height: screenHeight * 0.13,
                child: SizedBox(
                    height: screenHeight * 0.066,
                    child: TextFormField(
                        focusNode: _emailFocus,
                        keyboardType: TextInputType.emailAddress,
                        controller: _email,
                        textInputAction: TextInputAction.done,
                        decoration: InputDecoration(
                            hintText: 'Enter your email',
                            hintStyle: GoogleFonts.inter(
                                color: AppColors.outlineBorderColor,
                                fontWeight: FontWeight.w400,
                                fontSize: 12.sp
                            ),
                            border: outlinedBorder,
                            enabledBorder: outlinedBorder,
                            focusedBorder: outlinedBorder
                        ),
                        // onChanged: (String val) => val.isEmpty ? value.setIsMobileLoginEmpty(true) : value.setIsMobileLoginEmpty(false),
                        onFieldSubmitted: (String val){}
                    )
                )
            ),
            Container(
                margin: EdgeInsets.symmetric(
                    vertical: screenHeight * 0.03
                ),
                width: double.infinity,
                height: screenHeight * 0.07,
                decoration: BoxDecoration(
                    color: AppColors.primaryColor,
                    borderRadius: BorderRadius.circular(10)
                ),
                alignment: Alignment.center,
                child: Text(
                    'Continue',
                    style: GoogleFonts.inter(
                        color: AppColors.whiteColor,
                        fontWeight: FontWeight.w600,
                        fontSize: 13.sp
                    )
                )
            )
          ]
        )
      )
    );

  }

}