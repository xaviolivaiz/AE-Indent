import 'package:ae_indent/src/features/auth/bloc/auth_bloc.dart';
import 'package:ae_indent/src/features/auth/bloc/auth_event.dart';
import 'package:ae_indent/src/features/auth/bloc/auth_state.dart';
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

class Login extends StatefulWidget {
  const Login({super.key});

  @override
  State<Login> createState() => _LoginState();
}

class _LoginState extends State<Login> {

  final FocusNode _emailFocus = FocusNode();
  final FocusNode _passwordFocus = FocusNode();
  final TextEditingController _email = TextEditingController();
  final TextEditingController _password = TextEditingController();
  final ValueNotifier<bool> _passwordObserver = ValueNotifier<bool>(true);
  final AuthBloc _authBloc = AuthBloc();

  @override
  void dispose() {

    super.dispose();
    _emailFocus.dispose();
    _passwordFocus.dispose();
    _email.dispose();
    _password.dispose();

  }

  @override
  Widget build(BuildContext context) {

    final double screenHeight = Utils.getActivityScreenHeight(context);
    final double screenWidth = Utils.getActivityScreenWidth(context);
    const OutlineInputBorder outlinedBorder =  OutlineInputBorder(
        borderRadius: BorderRadius.all(
            Radius.circular(8)
        ),
        borderSide: BorderSide(
            color: AppColors.outlineBorderColor,
          width: 1.3
        )
    );

    return PopScope(
      onPopInvoked: (bool val)=> SystemChannels.platform.invokeMethod('SystemNavigator.pop'),
      child: Scaffold(
        backgroundColor: AppColors.whiteColor,
        body: BlocConsumer<AuthBloc,AuthState>(
            bloc: _authBloc,
            listenWhen: (AuthState previous, AuthState current) => current is AuthActionState,
            buildWhen: (AuthState previous, AuthState current) => current is !AuthActionState,
            listener: (BuildContext context, AuthState state){

              if(state is LoggedInNavigationState){

                Navigator.pushNamed(context, RoutesName.homeActivity);

              }

            },
            builder: (BuildContext context, AuthState state){

              return SingleChildScrollView(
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
                                'Hi, Welcome Back! 👋',
                                style: GoogleFonts.inter(
                                    fontSize: 23.sp,
                                    fontWeight: FontWeight.w400,
                                    color: AppColors.blackColor
                                )
                            ),
                            SizedBox(
                                height: screenHeight * 0.007
                            ),
                            Text(
                                'Please Sign in to continue',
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
                                        textInputAction: TextInputAction.next,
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
                                height: screenHeight * 0.13,
                                child: SizedBox(
                                    height: screenHeight * 0.066,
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

                                                _emailFocus.unfocus();
                                                _passwordFocus.unfocus();

                                              }
                                          );

                                        }
                                    )
                                )
                            ),
                            Container(
                                width: double.infinity,
                                margin: EdgeInsets.symmetric(
                                    vertical: screenHeight * 0.03
                                ),
                                alignment: Alignment.centerRight,
                                child: InkWell(
                                    onTap: ()=> Navigator.pushNamed(context, RoutesName.forgetPasswordActivity),
                                    child: Text(
                                        'Forgot Password?',
                                        style: GoogleFonts.inter(
                                            decoration: TextDecoration.underline,
                                            decorationColor: AppColors.blackColor.withOpacity(0.4),
                                            color: AppColors.blackColor.withOpacity(0.4),
                                            fontWeight: FontWeight.w400,
                                            fontSize: 12.sp
                                        )
                                    )
                                )
                            ),
                            SizedBox(
                                height: screenHeight * 0.03
                            ),
                            LoadingButton(
                                title: 'Sign In',
                                btnWidth: double.infinity,
                                btnHeight: screenHeight * 0.07,
                                loading: state is SavingUsersDataState || state is LoggingInState ? true : false,
                                onPressed: (){

                                  if(_email.text == '' || _password.text == ''){

                                    Utils.toastMessage(
                                        message: 'Fill all the fields',
                                        bgColor: AppColors.errorBgColor
                                    );

                                  }else{

                                    _authBloc.add(LoginEvent(
                                        email: _email.text,
                                        password: _password.text
                                    ));

                                  }

                                }
                            ),
                            GestureDetector(
                                onTap: ()=> Navigator.pushNamed(context, RoutesName.registerActivity),
                                child: Container(
                                    margin: EdgeInsets.symmetric(
                                        vertical: screenHeight * 0.03
                                    ),
                                    width: double.infinity,
                                    height: screenHeight * 0.07,
                                    decoration: BoxDecoration(
                                        border: Border.all(
                                          color: AppColors.primaryColor,
                                        ),
                                        color: AppColors.whiteColor,
                                        borderRadius: BorderRadius.circular(10)
                                    ),
                                    alignment: Alignment.center,
                                    child: Text(
                                        'Create Account',
                                        style: GoogleFonts.inter(
                                            color: AppColors.blackColor,
                                            fontWeight: FontWeight.w600,
                                            fontSize: 13.sp
                                        )
                                    )
                                )
                            )
                          ]
                      )
                  )
              );

            }
        )
      )
    );

  }

}