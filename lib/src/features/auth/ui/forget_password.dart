import 'package:ae_indent/src/res/colors/app_colors.dart';
import 'package:ae_indent/src/res/components/appbar_widgets.dart';
import 'package:ae_indent/src/res/components/auth/auth_widgets.dart';
import 'package:ae_indent/src/res/components/loading_button.dart';
import 'package:ae_indent/src/utils/routes/routes_name.dart';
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
            vertical: MediaQuery.sizeOf(context).height * 0.055,
            horizontal: MediaQuery.sizeOf(context).width * 0.045
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            _appbarWidgets.leadingBackButton(
                onPressed: ()=> Navigator.pushNamed(context, RoutesName.loginActivity)
            ),
            SizedBox(
                height: MediaQuery.sizeOf(context).height * 0.015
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
                height: MediaQuery.sizeOf(context).height * 0.007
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
                height: MediaQuery.sizeOf(context).height * 0.03
            ),
            AuthWidgets.fullWidthTextField(
                context: context,
                label: 'E-mail',
                height: MediaQuery.sizeOf(context).height * 0.13,
                child: SizedBox(
                    height: MediaQuery.sizeOf(context).height * 0.066,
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
                        )
                    )
                )
            ),
            Padding(
                padding:  EdgeInsets.symmetric(
                    vertical: MediaQuery.sizeOf(context).height * 0.03
                ),
                child: LoadingButton(
                    title: 'Continue',
                    onPressed: ()=> Navigator.pushNamed(context, RoutesName.otpAuthActivity),
                    btnWidth: double.infinity,
                    btnHeight: MediaQuery.sizeOf(context).height * 0.07
                )
            )
          ]
        )
      )
    );

  }

}