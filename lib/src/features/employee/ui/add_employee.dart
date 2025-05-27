import 'dart:io';

import 'package:ae_indent/src/features/auth/bloc/auth_bloc.dart';
import 'package:ae_indent/src/features/auth/bloc/auth_event.dart';
import 'package:ae_indent/src/features/auth/bloc/auth_state.dart';
import 'package:ae_indent/src/features/employee/bloc/employee_bloc.dart';
import 'package:ae_indent/src/features/employee/bloc/employee_event.dart';
import 'package:ae_indent/src/features/employee/bloc/employee_state.dart';
import 'package:ae_indent/src/models/api_models/registration_data_model.dart';
import 'package:ae_indent/src/res/colors/app_colors.dart';
import 'package:ae_indent/src/res/components/appbar_widgets.dart';
import 'package:ae_indent/src/res/components/auth/auth_widgets.dart';
import 'package:ae_indent/src/res/components/auth/form_validation.dart';
import 'package:ae_indent/src/res/components/loading_button.dart';
import 'package:ae_indent/src/utils/routes/routes_name.dart';
import 'package:ae_indent/src/utils/utils.dart';
import 'package:dio/dio.dart';
import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:image_picker/image_picker.dart';

class AddEmployee extends StatefulWidget {
  const AddEmployee({super.key});

  @override
  State<AddEmployee> createState() => _AddEmployeeState();
}

class _AddEmployeeState extends State<AddEmployee> {

  final AppbarWidgets _appbarWidgets = AppbarWidgets();
  final TextEditingController _name = TextEditingController();
  final TextEditingController _email = TextEditingController();
  final TextEditingController _password = TextEditingController();
  final TextEditingController _confirmPassword = TextEditingController();
  final TextEditingController _mobile = TextEditingController();
  final TextEditingController _empId = TextEditingController();
  final TextEditingController _address = TextEditingController();
  final FocusNode _nameFocus = FocusNode();
  final FocusNode _emailFocus = FocusNode();
  final FocusNode _passwordFocus = FocusNode();
  final FocusNode _confirmPasswordFocus = FocusNode();
  final FocusNode _mobileFocus = FocusNode();
  final FocusNode _empIdFocus = FocusNode();
  final ValueNotifier<bool> _passwordObserver = ValueNotifier<bool>(true);
  final ValueNotifier<bool> _confirmPasswordObserver = ValueNotifier<bool>(true);
  final FocusNode _addressFocus = FocusNode();
  final ImagePicker _imagePicker = ImagePicker();
  final EmployeeBloc _employeeBloc = EmployeeBloc();
  final AuthBloc _authBloc = AuthBloc();

  Future<void> _selectImages() async{

    final XFile? selectedImage = await _imagePicker.pickImage(
        source: ImageSource.gallery
    );

    if(selectedImage != null){

      _employeeBloc.add(PickImageEvent(
          image: selectedImage.path
      ));

    }

  }

  Future<void> _pickImageFromCamera() async{

    final XFile? image = await _imagePicker.pickImage(
        source: ImageSource.camera
    );

    if(image != null){

      _employeeBloc.add(PickImageEvent(
          image: image.path
      ));

    }

  }

  @override
  void initState() {

    super.initState();

    _authBloc.add(FetchSavedUsersEvent());
    
    _employeeBloc.add(CounterEmployeesFetchEvent());

  }

  @override
  void dispose() {

    super.dispose();

    _name.dispose();
    _email.dispose();
    _password.dispose();
    _confirmPassword.dispose();
    _mobile.dispose();
    _empId.dispose();
    _nameFocus.dispose();
    _emailFocus.dispose();
    _passwordFocus.dispose();
    _confirmPasswordFocus.dispose();
    _mobileFocus.dispose();
    _empIdFocus.dispose();
    _address.dispose();
    _addressFocus.dispose();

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

    return BlocConsumer<EmployeeBloc,EmployeeState>(
        bloc: _employeeBloc,
        listenWhen: (EmployeeState previous, EmployeeState current) => current is EmployeeActionState,
        buildWhen: (EmployeeState previous, EmployeeState current) => current is !EmployeeActionState,
        listener: (BuildContext context , EmployeeState state){},
        builder: (BuildContext context, EmployeeState state){

          switch(state.runtimeType){

            case CounterEmployeesLoadingState:
              return const Scaffold(
                body: Center(
                    child: CircularProgressIndicator()
                )
              );

            case CounterEmployeesSuccessState:
              final CounterEmployeesSuccessState successState = state as CounterEmployeesSuccessState;
              return Scaffold(
                  appBar: AppBar(
                      leading: _appbarWidgets.leadingBackButton(
                          onPressed: ()=> Navigator.pop(context)
                      ),
                      title: _appbarWidgets.appbarTitle(
                          title: 'Add Employee'
                      ),
                      centerTitle: true,
                      forceMaterialTransparency: true
                  ),
                  body: SingleChildScrollView(
                      child: Padding(
                          padding: EdgeInsets.symmetric(
                              horizontal: MediaQuery.sizeOf(context).width * 0.033
                          ),
                          child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: <Widget>[
                                SizedBox(
                                    height: MediaQuery.sizeOf(context).height * 0.03
                                ),
                                Text(
                                    'Add Employee',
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
                                    'Please Add Employee Account',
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
                                    label: 'Name *',
                                    height: MediaQuery.sizeOf(context).height * 0.13,
                                    child: Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: <Widget>[
                                          SizedBox(
                                              height: MediaQuery.sizeOf(context).height * 0.066,
                                              child: TextFormField(
                                                  focusNode: _nameFocus,
                                                  keyboardType: TextInputType.name,
                                                  controller: _name,
                                                  textInputAction: TextInputAction.next,
                                                  decoration: InputDecoration(
                                                      hintText: 'Enter name',
                                                      hintStyle: GoogleFonts.inter(
                                                          color: AppColors.outlineBorderColor,
                                                          fontWeight: FontWeight.w400,
                                                          fontSize: 12.sp
                                                      ),
                                                      border: outlinedBorder,
                                                      enabledBorder: outlinedBorder,
                                                      focusedBorder: outlinedBorder
                                                  ),
                                                  onChanged: (String val){

                                                    if(val == ''){

                                                      _employeeBloc.add(
                                                          EmptyValidationClickedEvent(
                                                              isEnabled: true
                                                          )
                                                      );

                                                    }

                                                  },
                                                  onFieldSubmitted: (String val){

                                                    Utils.fieldFocusChange(
                                                        context: context,
                                                        currentFocus: _nameFocus,
                                                        nextFocus: _empIdFocus
                                                    );

                                                  }
                                              )
                                          ),
                                          Text(
                                              _employeeBloc.isEmptyValidation && _name.text == '' ? 'enter valid name' : '',
                                              style: GoogleFonts.inter(
                                                  fontSize: 10.sp,
                                                  fontWeight: FontWeight.bold,
                                                  color: AppColors.errorBgColor
                                              )
                                          )
                                        ]
                                    )
                                ),
                                AuthWidgets.fullWidthTextField(
                                    context: context,
                                    label: 'Employee Id *',
                                    height: MediaQuery.sizeOf(context).height * 0.13,
                                    child: Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: <Widget>[
                                          SizedBox(
                                              height: MediaQuery.sizeOf(context).height * 0.066,
                                              child: TextFormField(
                                                  focusNode: _empIdFocus,
                                                  keyboardType: TextInputType.text,
                                                  controller: _empId,
                                                  textInputAction: TextInputAction.next,
                                                  decoration: InputDecoration(
                                                      hintText: 'Enter id',
                                                      hintStyle: GoogleFonts.inter(
                                                          color: AppColors.outlineBorderColor,
                                                          fontWeight: FontWeight.w400,
                                                          fontSize: 12.sp
                                                      ),
                                                      border: outlinedBorder,
                                                      enabledBorder: outlinedBorder,
                                                      focusedBorder: outlinedBorder
                                                  ),
                                                  onChanged: (String val){

                                                    if(val == ''){

                                                      _employeeBloc.add(
                                                          EmptyValidationClickedEvent(
                                                              isEnabled: true
                                                          )
                                                      );

                                                    }

                                                  },
                                                  onFieldSubmitted: (String val){

                                                    Utils.fieldFocusChange(
                                                        context: context,
                                                        currentFocus: _empIdFocus,
                                                        nextFocus: _emailFocus
                                                    );

                                                  }
                                              )
                                          ),
                                          Text(
                                              _employeeBloc.isEmptyValidation && _empId.text == '' ? 'enter valid employee id' : '',
                                              style: GoogleFonts.inter(
                                                  fontSize: 10.sp,
                                                  fontWeight: FontWeight.bold,
                                                  color: AppColors.errorBgColor
                                              )
                                          )
                                        ]
                                    )
                                ),
                                AuthWidgets.fullWidthTextField(
                                    context: context,
                                    label: 'E-mail *',
                                    height: MediaQuery.sizeOf(context).height * 0.13,
                                    child: Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: <Widget>[
                                          SizedBox(
                                              height: MediaQuery.sizeOf(context).height * 0.066,
                                              child: TextFormField(
                                                  focusNode: _emailFocus,
                                                  keyboardType: TextInputType.emailAddress,
                                                  controller: _email,
                                                  textInputAction: TextInputAction.next,
                                                  decoration: InputDecoration(
                                                      hintText: 'Enter email',
                                                      hintStyle: GoogleFonts.inter(
                                                          color: AppColors.outlineBorderColor,
                                                          fontWeight: FontWeight.w400,
                                                          fontSize: 12.sp
                                                      ),
                                                      border: outlinedBorder,
                                                      enabledBorder: outlinedBorder,
                                                      focusedBorder: outlinedBorder
                                                  ),
                                                  onChanged: (String val){

                                                    if(val == ''){

                                                      _employeeBloc.add(
                                                          EmptyValidationClickedEvent(
                                                              isEnabled: true
                                                          )
                                                      );

                                                    }

                                                  },
                                                  onFieldSubmitted: (String val){

                                                    Utils.fieldFocusChange(
                                                        context: context,
                                                        currentFocus: _emailFocus,
                                                        nextFocus: _mobileFocus
                                                    );

                                                  }
                                              )
                                          ),
                                          Text(
                                              _employeeBloc.isEmptyValidation && _email.text == '' ? 'enter valid email' : '',
                                              style: GoogleFonts.inter(
                                                  fontSize: 10.sp,
                                                  fontWeight: FontWeight.bold,
                                                  color: AppColors.errorBgColor
                                              )
                                          )
                                        ]
                                    )
                                ),
                                AuthWidgets.fullWidthTextField(
                                    context: context,
                                    label: 'Phone Number *',
                                    height: MediaQuery.sizeOf(context).height * 0.13,
                                    child: Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: <Widget>[
                                          SizedBox(
                                              height: MediaQuery.sizeOf(context).height * 0.066,
                                              child: TextFormField(
                                                  focusNode: _mobileFocus,
                                                  keyboardType: TextInputType.phone,
                                                  controller: _mobile,
                                                  textInputAction: TextInputAction.next,
                                                  maxLength: 10,
                                                  inputFormatters: <TextInputFormatter>[
                                                    FormValidation.allowedIntegers
                                                  ],
                                                  decoration: InputDecoration(
                                                      counterText: '',
                                                      hintText: 'Enter phone number',
                                                      hintStyle: GoogleFonts.inter(
                                                          color: AppColors.outlineBorderColor,
                                                          fontWeight: FontWeight.w400,
                                                          fontSize: 12.sp
                                                      ),
                                                      border: outlinedBorder,
                                                      enabledBorder: outlinedBorder,
                                                      focusedBorder: outlinedBorder
                                                  ),
                                                  onChanged: (String val){

                                                    if(val == ''){

                                                      _employeeBloc.add(
                                                          EmptyValidationClickedEvent(
                                                              isEnabled: true
                                                          )
                                                      );

                                                    }

                                                  }
                                              )
                                          ),
                                          Text(
                                              _employeeBloc.isEmptyValidation && _mobile.text == '' ? 'enter valid phone number' : '',
                                              style: GoogleFonts.inter(
                                                  fontSize: 10.sp,
                                                  fontWeight: FontWeight.bold,
                                                  color: AppColors.errorBgColor
                                              )
                                          )
                                        ]
                                    )
                                ),
                                _employeeBloc.selectedImage == '' ?
                                AuthWidgets.fullWidthTextField(
                                    context: context,
                                    label: 'Profile Picture *',
                                    height: MediaQuery.sizeOf(context).height * 0.13,
                                    child: SizedBox(
                                        height: MediaQuery.sizeOf(context).height * 0.066,
                                        child: InkWell(
                                            onTap: (){

                                              showDialog(
                                                  context: context,
                                                  builder: (BuildContext context){

                                                    return Dialog(
                                                        insetPadding: const EdgeInsets.all(20),
                                                        child: SizedBox(
                                                            height: MediaQuery.sizeOf(context).height / 4,
                                                            child: Column(
                                                                mainAxisAlignment: MainAxisAlignment.spaceAround,
                                                                children: <Widget>[
                                                                  Text(
                                                                      'Select Image From',
                                                                      style: TextStyle(
                                                                          fontWeight: FontWeight.w700,
                                                                          fontSize: 16.00.sp,
                                                                          color: AppColors.primaryColor
                                                                      )
                                                                  ),
                                                                  Row(
                                                                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                                                                      children: <Widget>[
                                                                        InkWell(
                                                                            onTap: (){

                                                                              _selectImages();

                                                                              Navigator.pop(context);

                                                                            },
                                                                            child: Card(
                                                                                elevation: 5,
                                                                                child: Padding(
                                                                                    padding: const EdgeInsets.all(8),
                                                                                    child: Image.asset(
                                                                                        'assets/images/gallery.png',
                                                                                        height: MediaQuery.sizeOf(context).height * 0.1
                                                                                    )
                                                                                )
                                                                            )
                                                                        ),
                                                                        InkWell(
                                                                            onTap: (){

                                                                              _pickImageFromCamera();

                                                                              Navigator.pop(context);

                                                                            },
                                                                            child: Card(
                                                                                elevation: 5,
                                                                                child: Padding(
                                                                                    padding: const EdgeInsets.all(8),
                                                                                    child: Image.asset(
                                                                                        'assets/images/camera.png',
                                                                                        height: MediaQuery.sizeOf(context).height * 0.1
                                                                                    )
                                                                                )
                                                                            )
                                                                        )
                                                                      ]
                                                                  )
                                                                ]
                                                            )
                                                        )
                                                    );

                                                  }
                                              );

                                            },
                                            child: DottedBorder(
                                                color: AppColors.dottedBorderColor,
                                                borderType: BorderType.RRect,
                                                radius: const Radius.circular(8),
                                                padding: EdgeInsets.symmetric(
                                                    vertical: MediaQuery.sizeOf(context).width * 0.03,
                                                    horizontal: MediaQuery.sizeOf(context).width * 0.022
                                                ),
                                                child: Row(
                                                    children: <Widget>[
                                                      _employeeBloc.selectedImage == '' ?
                                                      SvgPicture.asset(
                                                          'assets/images/upload.svg'
                                                      ) :
                                                      const Icon(
                                                          Icons.done,
                                                          color: AppColors.greenColor
                                                      ),
                                                      SizedBox(
                                                          width: MediaQuery.sizeOf(context).width * 0.03
                                                      ),
                                                      Text(
                                                          _employeeBloc.selectedImage != '' ?
                                                          'Image Selected' : 'Upload Profile Picture',
                                                          style: GoogleFonts.inter(
                                                              color: _employeeBloc.selectedImage == '' ? AppColors.blackColor : AppColors.greenColor,
                                                              fontWeight: FontWeight.w500,
                                                              fontSize: 13.sp
                                                          )
                                                      )
                                                    ]
                                                )
                                            )
                                        )
                                    )
                                ) :
                                Image.file(
                                    File(_employeeBloc.selectedImage),
                                    fit: BoxFit.cover,
                                    height: MediaQuery.sizeOf(context).height * 0.08,
                                    width: MediaQuery.sizeOf(context).height * 0.1
                                ),
                                AuthWidgets.fullWidthTextField(
                                    context: context,
                                    label: 'Password *',
                                    height: MediaQuery.sizeOf(context).height * 0.13,
                                    child: Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: <Widget>[
                                          SizedBox(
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
                                                            hintText: 'Enter password',
                                                            hintStyle: GoogleFonts.inter(
                                                                color: AppColors.outlineBorderColor,
                                                                fontWeight: FontWeight.w400,
                                                                fontSize: 12.sp
                                                            ),
                                                            border: outlinedBorder,
                                                            enabledBorder: outlinedBorder,
                                                            focusedBorder: outlinedBorder
                                                        ),
                                                        onChanged: (String val){

                                                          if(val == ''){

                                                            _employeeBloc.add(
                                                                EmptyValidationClickedEvent(
                                                                    isEnabled: true
                                                                )
                                                            );

                                                          }

                                                        },
                                                        onFieldSubmitted: (String val){

                                                          _emailFocus.unfocus();
                                                          _passwordFocus.unfocus();

                                                        }
                                                    );

                                                  }
                                              )
                                          ),
                                          Text(
                                              _employeeBloc.isEmptyValidation && _password.text == '' ? 'enter password' : '',
                                              style: GoogleFonts.inter(
                                                  fontSize: 10.sp,
                                                  fontWeight: FontWeight.bold,
                                                  color: AppColors.errorBgColor
                                              )
                                          )
                                        ]
                                    )
                                ),
                                AuthWidgets.fullWidthTextField(
                                    context: context,
                                    label: 'Confirm Password *',
                                    height: MediaQuery.sizeOf(context).height * 0.13,
                                    child: Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: <Widget>[
                                          SizedBox(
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
                                                            hintText: 'Enter confirm password',
                                                            hintStyle: GoogleFonts.inter(
                                                                color: AppColors.outlineBorderColor,
                                                                fontWeight: FontWeight.w400,
                                                                fontSize: 12.sp
                                                            ),
                                                            border: outlinedBorder,
                                                            enabledBorder: outlinedBorder,
                                                            focusedBorder: outlinedBorder
                                                        ),
                                                        onChanged: (String val){

                                                          if(val == ''){

                                                            _employeeBloc.add(
                                                                EmptyValidationClickedEvent(
                                                                    isEnabled: true
                                                                )
                                                            );

                                                          }

                                                        },
                                                        onFieldSubmitted: (String val){

                                                          _nameFocus.unfocus();
                                                          _emailFocus.unfocus();
                                                          _passwordFocus.unfocus();
                                                          _confirmPasswordFocus.unfocus();
                                                          _mobileFocus.unfocus();
                                                          _empIdFocus.unfocus();

                                                        }
                                                    );

                                                  }
                                              )
                                          ),
                                          Text(
                                              _employeeBloc.isEmptyValidation && _confirmPassword.text == '' ? 'enter confirm password' : '',
                                              style: GoogleFonts.inter(
                                                  fontSize: 10.sp,
                                                  fontWeight: FontWeight.bold,
                                                  color: AppColors.errorBgColor
                                              )
                                          )
                                        ]
                                    )
                                ),
                                AuthWidgets.fullWidthTextField(
                                    context: context,
                                    label: 'Address *',
                                    height: MediaQuery.sizeOf(context).height * 0.13,
                                    child: Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: <Widget>[
                                          SizedBox(
                                              height: MediaQuery.sizeOf(context).height * 0.066,
                                              child: TextFormField(
                                                  focusNode: _addressFocus,
                                                  keyboardType: TextInputType.multiline,
                                                  controller: _address,
                                                  textInputAction: TextInputAction.done,
                                                  decoration: InputDecoration(
                                                      hintText: 'Enter address',
                                                      hintStyle: GoogleFonts.inter(
                                                          color: AppColors.outlineBorderColor,
                                                          fontWeight: FontWeight.w400,
                                                          fontSize: 12.sp
                                                      ),
                                                      border: outlinedBorder,
                                                      enabledBorder: outlinedBorder,
                                                      focusedBorder: outlinedBorder
                                                  ),
                                                  onChanged: (String val){

                                                    if(val == ''){

                                                      _employeeBloc.add(
                                                          EmptyValidationClickedEvent(
                                                              isEnabled: true
                                                          )
                                                      );

                                                    }

                                                  },
                                                  onFieldSubmitted: (String val){

                                                    Utils.fieldFocusChange(
                                                        context: context,
                                                        currentFocus: _emailFocus,
                                                        nextFocus: _mobileFocus
                                                    );

                                                  }
                                              )
                                          ),
                                          Text(
                                              _employeeBloc.isEmptyValidation && _address.text == '' ? 'enter valid address' : '',
                                              style: GoogleFonts.inter(
                                                  fontSize: 10.sp,
                                                  fontWeight: FontWeight.bold,
                                                  color: AppColors.errorBgColor
                                              )
                                          )
                                        ]
                                    )
                                ),
                                Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                                    children: <Widget>[
                                      Expanded(
                                          child: Row(
                                              children: <Widget>[
                                                Radio<bool>(
                                                    activeColor: AppColors.primaryColor,
                                                    value: true,
                                                    groupValue: _employeeBloc.isShift,
                                                    onChanged: (bool? val) => _employeeBloc.add(EmployeeTypeChangeEvent(
                                                        isShift: val ?? true
                                                    ))
                                                ),
                                                Expanded(
                                                    child: Text(
                                                        'Line Sales',
                                                        style: GoogleFonts.inter(
                                                            color: AppColors.textFieldLabelColor,
                                                            fontWeight: FontWeight.bold,
                                                            fontSize: 14.sp
                                                        )
                                                    )
                                                )
                                              ]
                                          )
                                      ),
                                      Expanded(
                                          child: Row(
                                              children: <Widget>[
                                                Radio<bool>(
                                                    activeColor: AppColors.primaryColor,
                                                    value: false,
                                                    groupValue: _employeeBloc.isShift,
                                                    onChanged: (bool? val) => _employeeBloc.add(EmployeeTypeChangeEvent(
                                                        isShift: val ?? false
                                                    ))
                                                ),
                                                Expanded(
                                                    child: Text(
                                                        'Counter Sales',
                                                        style: GoogleFonts.inter(
                                                            color: AppColors.textFieldLabelColor,
                                                            fontWeight: FontWeight.bold,
                                                            fontSize: 14.sp
                                                        )
                                                    )
                                                )
                                              ]
                                          )
                                      )
                                    ]
                                ),
                                SizedBox(
                                    height: MediaQuery.sizeOf(context).height * 0.03
                                ),
                                _employeeBloc.isShift ?
                                DropdownButton<String>(
                                    borderRadius: BorderRadius.circular(8),
                                    underline: const SizedBox(),
                                    value: _employeeBloc.assignedEmployee,
                                    icon: const Icon(
                                        Icons.keyboard_arrow_down,
                                        color: AppColors.blackColor
                                    ),
                                    isDense: true,
                                    isExpanded: true,
                                    style: TextStyle(
                                        fontWeight: FontWeight.w400,
                                        fontSize: 12.00.sp,
                                        color: AppColors.blackColor
                                    ),
                                    hint: Text(
                                        'Assign user',
                                        style: TextStyle(
                                            fontWeight: FontWeight.w400,
                                            fontSize: 12.00.sp,
                                            color: AppColors.blackColor
                                        )
                                    ),
                                    items: successState.items.map<DropdownMenuItem<String>>((String val){

                                      return DropdownMenuItem<String>(
                                          value: val,
                                          child: Text(
                                              val
                                          )
                                      );

                                    }).toList(),
                                    onChanged: (String? val)=> _employeeBloc.add(SelectedAssignedEmployeeEvent(
                                        assignedEmployee: val.toString()
                                    ))
                                ) :
                                const SizedBox(),
                                SizedBox(
                                    height: MediaQuery.sizeOf(context).height * 0.03
                                ),
                                BlocConsumer<AuthBloc,AuthState>(
                                    bloc: _authBloc,
                                    listenWhen: (AuthState previous, AuthState current) => current is AuthActionState,
                                    buildWhen: (AuthState previous, AuthState current) => current is !AuthActionState,
                                    listener: (BuildContext context, AuthState authState){

                                      if(authState is LogoutSuccessNavigationState){

                                        Navigator.pushNamed(context, RoutesName.loginActivity);

                                      }

                                    },
                                    builder: (BuildContext context, AuthState authState){

                                      switch(authState.runtimeType){

                                        case FetchingSavedUsersState:
                                          return const Center(
                                              child: CircularProgressIndicator()
                                          );

                                        case FetchedSavedUsersState:

                                          final FetchedSavedUsersState authSuccessData = authState as FetchedSavedUsersState;

                                          return LoadingButton(
                                              title: 'Submit',
                                              btnWidth: MediaQuery.sizeOf(context).width / 1.1,
                                              btnHeight: MediaQuery.sizeOf(context).height * 0.066,
                                              loading: state is RegisteringState ? true : false,
                                              onPressed: () async{

                                                if(FormValidation.isEmpty(_name.text) || FormValidation.isEmpty(_email.text) || FormValidation.isEmpty(_employeeBloc.selectedImage) || FormValidation.isEmpty(_password.text) || FormValidation.isEmpty(_confirmPassword.text) || FormValidation.isEmpty(_empId.text) || FormValidation.isEmpty(_mobile.text) || FormValidation.isEmpty(_address.text)){

                                                  Utils.toastMessage(
                                                      message: 'Please fill all fields',
                                                      bgColor: AppColors.errorBgColor
                                                  );

                                                }else if(_password.text != _confirmPassword.text){

                                                  Utils.toastMessage(
                                                      message: "Passwords didn't match",
                                                      bgColor: AppColors.errorBgColor
                                                  );

                                                }else if(FormValidation.isDuplicate(_mobile.text, 10)){

                                                  Utils.toastMessage(
                                                      message: 'Enter valid phone number',
                                                      bgColor: AppColors.errorBgColor
                                                  );

                                                } else if(_employeeBloc.isShift && _employeeBloc.assignedEmployee == null){

                                                  Utils.toastMessage(
                                                      message: 'Assign the employee',
                                                      bgColor: AppColors.errorBgColor
                                                  );

                                                } else{

                                                  final RegistrationDataModel data = RegistrationDataModel(
                                                      name: _name.text,
                                                      email: _email.text,
                                                      password: _password.text,
                                                      type: 'employee',
                                                      image: await MultipartFile.fromFile(_employeeBloc.selectedImage),
                                                      ownerId: authSuccessData.items.empId,
                                                      empId: _empId.text,
                                                      mobile: _mobile.text,
                                                      address: _address.text,
                                                      isShift: _employeeBloc.isShift,
                                                    assignedTo: _employeeBloc.isShift ? _employeeBloc.assignedEmployee : authSuccessData.items.email
                                                  );

                                                  _authBloc.add(RegistrationEvent(
                                                      data: data.toJson()
                                                  ));

                                                }

                                              }
                                          );

                                        case FetchSavedUsersErrorState:
                                          return const Center(
                                              child: CircularProgressIndicator()
                                          );

                                        default:
                                          return const Center(
                                              child: CircularProgressIndicator()
                                          );

                                      }

                                    }
                                ),
                                SizedBox(
                                    height: MediaQuery.sizeOf(context).height * 0.03
                                )
                              ]
                          )
                      )
                  )
              );

            case CounterEmployeesErrorState:
              return const Scaffold(
                body: Center(
                    child: CircularProgressIndicator()
                )
              );

            default:
              return Container();

          }

        }
    );

  }

}