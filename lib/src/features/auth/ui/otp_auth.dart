import 'dart:developer';

import 'package:ae_indent/src/features/auth/bloc/auth_bloc.dart';
import 'package:ae_indent/src/features/auth/bloc/auth_event.dart';
import 'package:ae_indent/src/features/auth/bloc/auth_state.dart';
import 'package:ae_indent/src/models/api_models/registration_data_model.dart';
import 'package:ae_indent/src/res/colors/app_colors.dart';
import 'package:ae_indent/src/res/components/auth/form_validation.dart';
import 'package:ae_indent/src/res/components/loading_button.dart';
import 'package:ae_indent/src/utils/date_format.dart';
import 'package:ae_indent/src/utils/routes/routes_name.dart';
import 'package:ae_indent/src/utils/utils.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:otp_text_field/otp_field.dart';
import 'package:otp_text_field/otp_field_style.dart';
import 'package:otp_text_field/style.dart';
import 'package:timer_count_down/timer_count_down.dart';

class OtpAuth extends StatefulWidget {

  final RegistrationDataModel data;
  final String otp;

  const OtpAuth({super.key, required this.data, required this.otp});

  @override
  State<OtpAuth> createState() => _OtpAuthState();
}

class _OtpAuthState extends State<OtpAuth> {

  final OtpFieldController _otpController = OtpFieldController();
  final AuthBloc _authBloc = AuthBloc();

  @override
  void initState() {

    super.initState();

    log(widget.otp.toString());

  }

  @override
  Widget build(BuildContext context) {

    final double screenHeight = Utils.getActivityScreenHeight(context);
    final double screenWidth = Utils.getActivityScreenWidth(context);

    return PopScope(
      onPopInvoked: (bool val)=>Navigator.pushNamed(context, RoutesName.loginActivity),
      child: Scaffold(
          backgroundColor: AppColors.whiteColor,
          body: SingleChildScrollView(
              child: Padding(
                  padding: EdgeInsets.symmetric(
                      vertical: screenHeight * 0.01,
                      horizontal: screenWidth * 0.05
                  ),
                  child: BlocConsumer<AuthBloc,AuthState>(
                      bloc: _authBloc,
                      listenWhen: (AuthState previous, AuthState current)=> current is AuthActionState,
                      buildWhen: (AuthState previous, AuthState current)=> current is !AuthActionState,
                      listener: (BuildContext context, AuthState state){

                        if(state is NavigateToVerifyOtpState){

                          Navigator.pushNamed(context, RoutesName.otpAuthActivity, arguments: <dynamic>[widget.data, state.responseData.data.toString()]);

                        }

                        if(state is FailedOtpToastState){

                          Utils.flushBarMessage(
                              title: 'Error',
                              message: state.message,
                              bgColor: AppColors.errorBgColor,
                              context: context
                          );

                        }

                        if(state is RegistrationSuccessNavigationState){

                          Navigator.pushNamed(context, RoutesName.verificationResultActivity);

                        }

                        if(state is RegistrationFailedToastState){

                          Utils.flushBarMessage(
                              title: 'Error',
                              message: state.message,
                              bgColor: AppColors.errorBgColor,
                              context: context
                          );

                        }

                      },
                      builder: (BuildContext context, AuthState state){

                        return Column(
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
                                  onCompleted: (String val)=> _authBloc.add(SaveOtpEvent(
                                      otpCode: val.toString()
                                  ))
                              ),
                              SizedBox(
                                  height: screenHeight * 0.045
                              ),
                              Center(
                                  child: _authBloc.countdownCompleted == false ?
                                  Countdown(
                                      seconds: 120,
                                      onFinished: ()=> _authBloc.add(CompleteCountdownEvent()),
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
                                  ) :
                                  InkWell(
                                      onTap: state is SendingOtpState ? (){} :
                                          ()=> _authBloc.add(SendOtpEvent(
                                          email: widget.data.email.toString()
                                      )),
                                      child: state is SendingOtpState ?
                                      const CircularProgressIndicator() :
                                      Text(
                                          'Send code again',
                                          style: GoogleFonts.inter(
                                              fontSize: 14.sp,
                                              fontWeight: FontWeight.w600,
                                              color: AppColors.primaryColor
                                          )
                                      )
                                  )
                              ),
                              Padding(
                                  padding:  EdgeInsets.symmetric(
                                      vertical: screenHeight * 0.03
                                  ),
                                  child: LoadingButton(
                                      title: 'Verify',
                                      loading: state is RegisteringState ? true : false,
                                      onPressed: (){

                                        if(widget.otp != _authBloc.userOtpCode){

                                          Utils.toastMessage(
                                              message: 'Wrong otp',
                                              bgColor: AppColors.errorBgColor
                                          );

                                        }else{

                                          _authBloc.add(RegistrationEvent(
                                              data: widget.data.toJson()
                                          ));

                                        }

                                      },
                                      btnWidth: double.infinity,
                                      btnHeight: screenHeight * 0.07
                                  )
                              )
                            ]
                        );

                      }
                  )
              )
          )
      )
    );

  }

}