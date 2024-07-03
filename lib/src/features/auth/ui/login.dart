import 'package:ae_indent/src/features/auth/cubit/email_auth_cubit.dart';
import 'package:ae_indent/src/features/auth/cubit/email_auth_state.dart';
import 'package:ae_indent/src/features/auth/cubit/google_auth_cubit.dart';
import 'package:ae_indent/src/features/auth/cubit/google_auth_state.dart';
import 'package:ae_indent/src/res/colors/app_colors.dart';
import 'package:ae_indent/src/res/components/form_validation.dart';
import 'package:ae_indent/src/utils/routes/routes_name.dart';
import 'package:ae_indent/src/utils/utils.dart';
import 'package:firebase_analytics/firebase_analytics.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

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
  final FirebaseAnalytics _analytics = FirebaseAnalytics.instance;

  @override
  void initState() {

    super.initState();
    _analytics.setAnalyticsCollectionEnabled(true);

  }

  @override
  Widget build(BuildContext context) {

    final double screenHeight = Utils.getActivityScreenHeight(context);
    final double screenWidth = Utils.getActivityScreenWidth(context);
    ScreenUtil.init(context);

    return Scaffold(
      backgroundColor: AppColors.greyBgColor,
      appBar: AppBar(
        backgroundColor: AppColors.greyBgColor,
        actions: <Widget>[
          Image.asset(
            'assets/images/app_logo.png'
          )
        ]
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
              Text(
                'Sign in',
                style: TextStyle(
                  fontSize: 23.sp,
                  fontWeight: FontWeight.bold,
                  color: AppColors.blueTextColor
                )
              ),
              SizedBox(
                height: screenHeight * 0.1
              ),
              TextFormField(
                focusNode: _emailFocus,
                  keyboardType: TextInputType.emailAddress,
                  controller: _email,
                  textInputAction: TextInputAction.done,
                  decoration: InputDecoration(
                    labelText: 'Email Address',
                    labelStyle: TextStyle(
                      color: _emailFocus.hasFocus ? AppColors.blueTextColor : AppColors.blackColor,
                      fontSize: 14.sp
                    ),
                    focusedBorder: const UnderlineInputBorder(
                      borderSide: BorderSide(
                        color: AppColors.blueTextColor
                      )
                    )
                  ),
                  // onChanged: (String val) => val.isEmpty ? value.setIsMobileLoginEmpty(true) : value.setIsMobileLoginEmpty(false),
                  onFieldSubmitted: (String val){

                    Utils.fieldFocusChange(
                        context: context,
                        currentFocus: _emailFocus,
                        nextFocus: _passwordFocus
                    );

                  }
              ),
              TextFormField(
                focusNode: _passwordFocus,
                  controller: _password,
                  keyboardType: TextInputType.text,
                  textInputAction: TextInputAction.done,
                  inputFormatters: <TextInputFormatter>[
                    FormValidation.ignoreDots
                  ],
                  decoration: InputDecoration(
                      labelText: 'Password',
                      labelStyle: TextStyle(
                          color: _passwordFocus.hasFocus ? AppColors.blueTextColor : AppColors.blackColor,
                          fontSize: 14.sp
                      ),
                      focusedBorder: const UnderlineInputBorder(
                          borderSide: BorderSide(
                              color: AppColors.blueTextColor
                          )
                      )
                  ),
                  // onChanged: (String val) => val.isEmpty ? value.setIsMobileLoginEmpty(true) : value.setIsMobileLoginEmpty(false),
                  onFieldSubmitted: (String val){

                    _emailFocus.unfocus();
                    _passwordFocus.unfocus();

                  }
              ),
              SizedBox(
                  height: screenHeight * 0.03
              ),
              BlocConsumer<EmailAuthCubit, EmailAuthState>(
                listenWhen: (EmailAuthState previous, EmailAuthState current) => current is EmailActionState,
                buildWhen: (EmailAuthState previous, EmailAuthState current) => current is !EmailActionState,
                listener: (BuildContext context, EmailAuthState state){

                  if(state is NavigateToAccountState){}

                },
                  builder: (BuildContext context, EmailAuthState state){

                    return Align(
                      alignment: Alignment.centerRight,
                      child: InkWell(
                        onTap: state is EmailLoginLoadingState ? null : (){

                          if(FormValidation.isEmpty(_email.text) || FormValidation.isEmpty(_password.text)){

                            Utils.toastMessage(
                                message: 'Fill all the fields',
                                bgColor: AppColors.errorBgColor
                            );

                          }else if(FormValidation.isNotEmail(_email.text)) {

                            Utils.toastMessage(
                                message: 'Enter a valid email',
                                bgColor: AppColors.errorBgColor
                            );

                          }else{

                            context.read<EmailAuthCubit>().emailLogin(
                                email: _email.text,
                                password: _password.text
                            );

                          }

                        },
                        child: Container(
                          width: screenWidth * 0.3,
                          height: screenHeight * 0.07,
                          decoration: BoxDecoration(
                              color: AppColors.blackColor,
                              borderRadius: BorderRadius.circular(10)
                          ),
                          alignment: Alignment.center,
                          child: state is EmailLoginLoadingState ?
                          const CircularProgressIndicator() :
                          Text(
                              'Continue',
                            style: TextStyle(
                              color: AppColors.whiteColor,
                              fontWeight: FontWeight.bold,
                              fontSize: 13.sp
                            )
                          )
                        )
                      )
                    );

                  }
              ),
              SizedBox(
                  height: screenHeight * 0.05
              ),
              Row(
                  children: <Widget>[
                    const Expanded(
                        child: Divider()
                    ),
                    SizedBox(
                      width: screenWidth * 0.03
                    ),
                    const Text(
                        'or'
                    ),
                    SizedBox(
                      width: screenWidth * 0.03
                    ),
                    const Expanded(
                        child: Divider()
                    )
                  ]
              ),
              SizedBox(
                  height: screenHeight * 0.045
              ),
              Center(
                child: BlocConsumer<GoogleAuthCubit, GoogleAuthState>(
                    listenWhen: (GoogleAuthState previous, GoogleAuthState current) => current is GoogleAuthActionState,
                    buildWhen: (GoogleAuthState previous, GoogleAuthState current) => current is !GoogleAuthActionState,
                  listener: (BuildContext context, GoogleAuthState state){

                      if(state is NavigateToAdminAccountState){

                        Navigator.pushNamed(context, RoutesName.inventoryHomeActivity);

                      }

                  },
                  builder: (BuildContext context, GoogleAuthState state){

                    return InkWell(
                      onTap: state is GoogleAuthLoadingState ? null : ()=> context.read<GoogleAuthCubit>().googleLogin(),
                      child: Container(
                        alignment: Alignment.center,
                        width: double.infinity,
                        height: screenHeight * 0.08,
                        decoration: BoxDecoration(
                          color: AppColors.whiteColor,
                          borderRadius: BorderRadius.circular(18)
                        ),
                        child: state is GoogleAuthLoadingState ? const CircularProgressIndicator() :
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: <Widget>[
                            SvgPicture.asset(
                              'assets/images/google_icon.svg'
                            ),
                            SizedBox(
                              width: screenWidth * 0.022
                            ),
                            Text(
                                'Continue with Google',
                              style: TextStyle(
                                fontSize: 16.sp
                              )
                            )
                          ]
                        )
                      )
                    );

                  }
                )
              )
            ]
          )
        )
      ),
      bottomNavigationBar: BottomAppBar(
        height: screenHeight * 0.2,
        padding: EdgeInsets.zero,
        child: Image.asset(
          'assets/images/milk_background.png',
          filterQuality: FilterQuality.high,
          fit: BoxFit.fitWidth
        )
      )
    );

  }

}