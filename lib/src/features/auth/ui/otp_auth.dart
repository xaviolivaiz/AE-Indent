import 'package:ae_indent/src/res/colors/app_colors.dart';
import 'package:ae_indent/src/res/components/auth/form_validation.dart';
import 'package:ae_indent/src/utils/date_format.dart';
import 'package:ae_indent/src/utils/routes/routes_name.dart';
import 'package:ae_indent/src/utils/utils.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:otp_text_field/otp_field.dart';
import 'package:otp_text_field/otp_field_style.dart';
import 'package:otp_text_field/style.dart';
import 'package:timer_count_down/timer_count_down.dart';

class OtpAuth extends StatefulWidget {
  const OtpAuth({super.key});

  @override
  State<OtpAuth> createState() => _OtpAuthState();
}

class _OtpAuthState extends State<OtpAuth> {

  final OtpFieldController _otpController = OtpFieldController();
  bool _countdownCompleted = false;

  @override
  Widget build(BuildContext context) {

    final double screenHeight = Utils.getActivityScreenHeight(context);
    final double screenWidth = Utils.getActivityScreenWidth(context);
    ScreenUtil.init(context);

    return Scaffold(
        backgroundColor: AppColors.whiteColor,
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
                          height: screenHeight * 0.15
                      ),
                      Text(
                          'Verify Account',
                          style: GoogleFonts.inter(
                              fontSize: 25.sp,
                              fontWeight: FontWeight.w600,
                              color: AppColors.primaryColor
                          )
                      ),
                      SizedBox(
                          height: screenHeight * 0.007
                      ),
                      Text(
                          'We’ve sent an SMS with an activation code to your Email',
                          style: GoogleFonts.inter(
                              fontSize: 12.sp,
                              fontWeight: FontWeight.w400,
                              color: AppColors.blackColor.withOpacity(0.5)
                          )
                      ),
                      SizedBox(
                          height: screenHeight * 0.03
                      ),
                      OTPTextField(
                        textFieldAlignment: MainAxisAlignment.spaceAround,
                          controller: _otpController,
                          length: 6,
                          outlineBorderRadius: 4,
                          width: screenWidth / 1.1,
                          fieldWidth: screenWidth * 0.13,
                          fieldStyle: FieldStyle.box,
                          inputFormatter: <TextInputFormatter>[
                            FormValidation.allowedIntegers,
                            FormValidation.ignoreDots
                          ],
                          style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              color: AppColors.blackColor
                          ),
                          otpFieldStyle: OtpFieldStyle(
                              focusBorderColor: AppColors.blackColor.withOpacity(0.2),
                              enabledBorderColor: AppColors.blackColor.withOpacity(0.2)
                          ),
                          onCompleted: (String val){}
                      ),
                      SizedBox(
                          height: screenHeight * 0.045
                      ),
                      _countdownCompleted == false ?
                      const SizedBox() :
                      Center(
                        child: Text(
                          'Send code again',
                            style: GoogleFonts.inter(
                                fontSize: 14.sp,
                                fontWeight: FontWeight.w600,
                                color: AppColors.primaryColor
                            )
                        )
                      ),
                      _countdownCompleted == false ?
                      Center(
                        child: Countdown(
                            seconds: 120,
                            onFinished: (){

                              setState(() {

                                _countdownCompleted = true;

                              });

                            },
                            build: (BuildContext context, double time){

                              return RichText(
                                text: TextSpan(
                                  text: 'Send code again\t\t',
                                  style: GoogleFonts.inter(
                                      fontSize: 14.sp,
                                      fontWeight: FontWeight.w600,
                                      color: AppColors.blackColor
                                  ),
                                  children: <InlineSpan>[
                                    TextSpan(
                                      text: DateFormat.formattedTime(
                                          timeInSecond: time.toInt()
                                      ),
                                      style: GoogleFonts.inter(
                                          fontSize: 14.sp,
                                          fontWeight: FontWeight.w400,
                                          color: AppColors.blackColor.withOpacity(0.5)
                                      )
                                    )
                                  ]
                                )
                              );

                            }
                        )
                      ) :
                      InkWell(
                        onTap: ()=> Navigator.pushNamed(context, RoutesName.verificationResultActivity),
                        child: Container(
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
                                'Verify',
                                style: GoogleFonts.inter(
                                    color: AppColors.whiteColor,
                                    fontWeight: FontWeight.w600,
                                    fontSize: 13.sp
                                )
                            )
                        ),
                      )
                    ]
                )
            )
        )
    );

  }

}