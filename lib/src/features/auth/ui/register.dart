import 'package:ae_indent/src/features/auth/bloc/auth_bloc.dart';
import 'package:ae_indent/src/features/auth/bloc/auth_event.dart';
import 'package:ae_indent/src/features/auth/bloc/auth_state.dart';
import 'package:ae_indent/src/models/api_models/registration_data_model.dart';
import 'package:ae_indent/src/res/colors/app_colors.dart';
import 'package:ae_indent/src/res/components/auth/auth_widgets.dart';
import 'package:ae_indent/src/res/components/auth/form_validation.dart';
import 'package:ae_indent/src/res/components/loading_button.dart';
import 'package:ae_indent/src/utils/routes/routes_name.dart';
import 'package:ae_indent/src/utils/utils.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

class Register extends StatefulWidget {
  const Register({super.key});

  @override
  State<Register> createState() => _RegisterState();
}

class _RegisterState extends State<Register> {

  final FocusNode _nameFocus = FocusNode();
  final FocusNode _emailFocus = FocusNode();
  final FocusNode _passwordFocus = FocusNode();
  final FocusNode _confirmPasswordFocus = FocusNode();
  final TextEditingController _name = TextEditingController();
  final TextEditingController _email = TextEditingController();
  final TextEditingController _password = TextEditingController();
  final TextEditingController _confirmPassword = TextEditingController();
  final ValueNotifier<bool> _passwordObserver = ValueNotifier<bool>(true);
  final ValueNotifier<bool> _confirmPasswordObserver = ValueNotifier<bool>(true);
  final AuthBloc _authBloc = AuthBloc();

  @override
  void dispose() {

    super.dispose();
    _nameFocus.dispose();
    _emailFocus.dispose();
    _passwordFocus.dispose();
    _confirmPasswordFocus.dispose();
    _name.dispose();
    _email.dispose();
    _password.dispose();
    _confirmPassword.dispose();

  }

  @override
  Widget build(BuildContext context) {

    const OutlineInputBorder outlinedBorder = OutlineInputBorder(
        borderRadius: BorderRadius.all(
            Radius.circular(8)
        ),
        borderSide: BorderSide(
            color: AppColors.outlineBorderColor,
            width: 1.3
        )
    );

    return PopScope(
        canPop: false,
        onPopInvoked: (bool val)=>Navigator.pushNamed(context, RoutesName.loginActivity),
      child: Scaffold(
          backgroundColor: AppColors.whiteColor,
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
                            height: MediaQuery.sizeOf(context).height * 0.15
                        ),
                        Text(
                            'Register',
                            style: GoogleFonts.inter(
                                fontSize: 25.sp,
                                fontWeight: FontWeight.w600,
                                color: AppColors.primaryColor
                            )
                        ),
                        SizedBox(
                            height: MediaQuery.sizeOf(context).height * 0.007
                        ),
                        Text(
                            'Please Register your Account',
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
                            label: 'First Name',
                            height: MediaQuery.sizeOf(context).height * 0.13,
                            child: SizedBox(
                                height: MediaQuery.sizeOf(context).height * 0.066,
                                child: TextFormField(
                                    focusNode: _nameFocus,
                                    keyboardType: TextInputType.name,
                                    controller: _name,
                                    textInputAction: TextInputAction.done,
                                    decoration: InputDecoration(
                                        hintText: 'Enter your name',
                                        hintStyle: GoogleFonts.inter(
                                            color: AppColors.outlineBorderColor,
                                            fontWeight: FontWeight.w400,
                                            fontSize: 12.sp
                                        ),
                                        border: outlinedBorder,
                                        enabledBorder: outlinedBorder,
                                        focusedBorder: outlinedBorder
                                    ),
                                    onFieldSubmitted: (String val){

                                      Utils.fieldFocusChange(
                                          context: context,
                                          currentFocus: _nameFocus,
                                          nextFocus: _emailFocus
                                      );

                                    }
                                )
                            )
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
                                    ),
                                    // onChanged: (String val) => val.isEmpty ? value.setIsMobileLoginEmpty(true) : value.setIsMobileLoginEmpty(false),
                                    onFieldSubmitted: (String val){

                                      Utils.fieldFocusChange(
                                          context: context,
                                          currentFocus: _emailFocus,
                                          nextFocus: _passwordFocus
                                      );

                                    }
                                )
                            )
                        ),
                        AuthWidgets.fullWidthTextField(
                            context: context,
                            label: 'Password',
                            height: MediaQuery.sizeOf(context).height * 0.13,
                            child: SizedBox(
                                height: MediaQuery.sizeOf(context).height * 0.066,
                                child: ValueListenableBuilder<bool>(
                                    valueListenable: _passwordObserver,
                                    builder: (BuildContext context, bool visibility, Widget? child){

                                      return TextFormField(
                                          focusNode: _passwordFocus,
                                          controller: _password,
                                          keyboardType: TextInputType.text,
                                          textInputAction: TextInputAction.done,
                                          inputFormatters: <TextInputFormatter>[
                                            FormValidation.ignoreDots
                                          ],
                                          obscureText: _passwordObserver.value,
                                          obscuringCharacter: '*',
                                          decoration: InputDecoration(
                                              suffixIcon: InkWell(
                                                  onTap: () => _passwordObserver.value = !_passwordObserver.value,
                                                  child: Icon(
                                                      _passwordObserver.value == false ?
                                                      Icons.visibility : Icons.visibility_off,
                                                      color: AppColors.eyeIconColor
                                                  )
                                              ),
                                              hintText: 'Enter your password',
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
                                          onFieldSubmitted: (String val){

                                            Utils.fieldFocusChange(
                                                context: context,
                                                currentFocus: _passwordFocus,
                                                nextFocus: _confirmPasswordFocus
                                            );

                                          }
                                      );

                                    }
                                )
                            )
                        ),
                        AuthWidgets.fullWidthTextField(
                            context: context,
                            label: 'Confirm Password',
                            height: MediaQuery.sizeOf(context).height * 0.13,
                            child: SizedBox(
                                height: MediaQuery.sizeOf(context).height * 0.066,
                                child: ValueListenableBuilder<bool>(
                                    valueListenable: _confirmPasswordObserver,
                                    builder: (BuildContext context, bool visibility, Widget? child){

                                      return TextFormField(
                                          focusNode: _confirmPasswordFocus,
                                          controller: _confirmPassword,
                                          keyboardType: TextInputType.text,
                                          textInputAction: TextInputAction.done,
                                          inputFormatters: <TextInputFormatter>[
                                            FormValidation.ignoreDots
                                          ],
                                          obscureText: _confirmPasswordObserver.value,
                                          obscuringCharacter: '*',
                                          decoration: InputDecoration(
                                              suffixIcon: InkWell(
                                                  onTap: () => _confirmPasswordObserver.value = !_confirmPasswordObserver.value,
                                                  child: Icon(
                                                      _confirmPasswordObserver.value == false ?
                                                      Icons.visibility : Icons.visibility_off,
                                                      color: AppColors.eyeIconColor
                                                  )
                                              ),
                                              hintText: 'Enter your password',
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
                                      );

                                    }
                                )
                            )
                        ),
                        Padding(
                            padding:  EdgeInsets.symmetric(
                                vertical: MediaQuery.sizeOf(context).height * 0.03
                            ),
                            child: BlocConsumer<AuthBloc,AuthState>(
                              bloc: _authBloc,
                              listenWhen: (AuthState previous, AuthState current)=> current is AuthActionState,
                              buildWhen: (AuthState previous, AuthState current)=> current is !AuthActionState,
                              listener: (BuildContext context, AuthState state){

                                if(state is VerifiedEmailNavigationState){

                                  _authBloc.add(SendOtpEvent(
                                      email: _email.text
                                  ));

                                }

                                if(state is VerifyEmailFailureToastState){

                                  Utils.flushBarMessage(
                                      title: 'Error',
                                      message: state.message,
                                      bgColor: AppColors.errorBgColor,
                                      context: context
                                  );

                                }

                                if(state is NavigateToVerifyOtpState){

                                  final RegistrationDataModel data = RegistrationDataModel(
                                      name: _name.text,
                                      email: _email.text,
                                      password: _password.text,
                                    type: 'employee'
                                  );

                                  Navigator.pushNamed(context, RoutesName.otpAuthActivity, arguments: <dynamic>[data, state.responseData.data.toString()]);

                                }

                                if(state is FailedOtpToastState){

                                  Utils.flushBarMessage(
                                      title: 'Error',
                                      message: state.message,
                                      bgColor: AppColors.errorBgColor,
                                      context: context
                                  );

                                }

                              },
                              builder: (BuildContext context, AuthState state){

                                return LoadingButton(
                                    title: 'Create Account',
                                    loading: state is VerifyingEmailState || state is SendingOtpState ? true : false,
                                    onPressed: state is VerifyingEmailState || state is SendingOtpState ? (){} : (){

                                      if(FormValidation.isEmpty(_name.text)){

                                        Utils.flushBarMessage(
                                            title: 'Invalid',
                                            message: 'Enter the name',
                                            context: context,
                                            bgColor: AppColors.errorBgColor
                                        );

                                      }else if(FormValidation.isEmpty(_email.text)){

                                        Utils.flushBarMessage(
                                            title: 'Invalid',
                                            message: 'Enter the email',
                                            context: context,
                                            bgColor: AppColors.errorBgColor
                                        );

                                      }else if(FormValidation.isEmpty(_password.text)){

                                        Utils.flushBarMessage(
                                            title: 'Invalid',
                                            message: 'Enter the password',
                                            context: context,
                                            bgColor: AppColors.errorBgColor
                                        );

                                      }else if(_password.text != _confirmPassword.text){

                                        Utils.flushBarMessage(
                                            title: 'Invalid',
                                            message: "Passwords didn't match",
                                            context: context,
                                            bgColor: AppColors.errorBgColor
                                        );

                                      }else if(FormValidation.isWeakPassword(_password.text)){

                                        Utils.flushBarMessage(
                                            title: 'Invalid',
                                            message: 'Password too weak',
                                            context: context,
                                            bgColor: AppColors.errorBgColor
                                        );

                                      }else{

                                        _authBloc.add(VerifyEmailEvent(
                                            email: _email.text
                                        ));

                                      }

                                    },
                                    btnWidth: double.infinity,
                                    btnHeight: MediaQuery.sizeOf(context).height * 0.07
                                );

                              }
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