import 'dart:io';

import 'package:ae_indent/src/features/employee/bloc/employee_bloc.dart';
import 'package:ae_indent/src/features/employee/bloc/employee_event.dart';
import 'package:ae_indent/src/features/employee/bloc/employee_state.dart';
import 'package:ae_indent/src/models/api_models/employee_data_model.dart';
import 'package:ae_indent/src/models/api_models/update_employee_model.dart';
import 'package:ae_indent/src/res/colors/app_colors.dart';
import 'package:ae_indent/src/res/components/appbar_widgets.dart';
import 'package:ae_indent/src/res/components/auth/auth_widgets.dart';
import 'package:ae_indent/src/res/components/auth/form_validation.dart';
import 'package:ae_indent/src/res/components/loading_button.dart';
import 'package:ae_indent/src/res/data_urls/api_urls.dart';
import 'package:ae_indent/src/utils/routes/routes_name.dart';
import 'package:ae_indent/src/utils/utils.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:dio/dio.dart';
import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:image_picker/image_picker.dart';

class EditEmployee extends StatefulWidget {

  final Data data;

  const EditEmployee({super.key, required this.data});

  @override
  State<EditEmployee> createState() => _EditEmployeeState();
}

class _EditEmployeeState extends State<EditEmployee> {

  final AppbarWidgets _appbarWidgets = AppbarWidgets();
  final TextEditingController _name = TextEditingController();
  final TextEditingController _email = TextEditingController();
  final TextEditingController _password = TextEditingController();
  final TextEditingController _confirmPassword = TextEditingController();
  final FocusNode _nameFocus = FocusNode();
  final FocusNode _emailFocus = FocusNode();
  final FocusNode _passwordFocus = FocusNode();
  final FocusNode _confirmPasswordFocus = FocusNode();
  final ValueNotifier<bool> _passwordObserver = ValueNotifier<bool>(true);
  final ValueNotifier<bool> _confirmPasswordObserver = ValueNotifier<bool>(true);
  final ImagePicker _imagePicker = ImagePicker();
  final EmployeeBloc _employeeBloc = EmployeeBloc();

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

    _name.text = widget.data.name.toString();
    _email.text = widget.data.email.toString();
    _password.text = widget.data.password.toString();
    _confirmPassword.text = widget.data.password.toString();

  }

  @override
  void dispose() {

    super.dispose();

    _name.dispose();
    _email.dispose();
    _password.dispose();
    _confirmPassword.dispose();
    _nameFocus.dispose();
    _emailFocus.dispose();
    _passwordFocus.dispose();
    _confirmPasswordFocus.dispose();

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

    return BlocConsumer<EmployeeBloc,EmployeeState>(
        bloc: _employeeBloc,
        listenWhen: (EmployeeState previous, EmployeeState current) => current is EmployeeActionState,
        buildWhen: (EmployeeState previous, EmployeeState current) => current is !EmployeeActionState,
        listener: (BuildContext context , EmployeeState state){

          if(state is SuccessNavigationState){

            Navigator.pushNamed(context, RoutesName.employeesActivity);

          }

          if(state is DeleteEmployeeErrorState){

            Utils.flushBarMessage(
                title: 'Error',
                message: 'employee not deleted',
                context: context,
                bgColor: AppColors.errorBgColor
            );

          }

          if(state is FailureToastState){

            Utils.flushBarMessage(
                title: 'Error',
                message: state.message,
                bgColor: AppColors.errorBgColor,
                context: context
            );

          }

        },
        builder: (BuildContext context, EmployeeState state){

          return Scaffold(
              appBar: AppBar(
                  leading: _appbarWidgets.leadingBackButton(
                      onPressed: ()=> Navigator.pushNamed(context, RoutesName.employeesActivity)
                  ),
                  title: _appbarWidgets.appbarTitle(
                      title: 'Update Employee'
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

                                          // Utils.fieldFocusChange(
                                          //     context: context,
                                          //     currentFocus: _emailFocus,
                                          //     nextFocus: _passwordFocus
                                          // );

                                        }
                                    )
                                )
                            ),
                            AuthWidgets.fullWidthTextField(
                                context: context,
                                label: 'Profile Picture',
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
                                                      'Image Selected' : 'Change Profile Picture',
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
                            ),
                            _employeeBloc.selectedImage == '' ?
                            CachedNetworkImage(
                              imageUrl: '${ApiUrls.imageUrl}${widget.data.image}',
                                fit: BoxFit.cover,
                                height: MediaQuery.sizeOf(context).height * 0.08,
                                width: MediaQuery.sizeOf(context).height * 0.1
                            ) :
                            Image.file(
                                File(_employeeBloc.selectedImage),
                                fit: BoxFit.cover,
                                height: MediaQuery.sizeOf(context).height * 0.08,
                                width: MediaQuery.sizeOf(context).height * 0.1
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

                                                _emailFocus.unfocus();
                                                _passwordFocus.unfocus();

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
                                              onFieldSubmitted: (String val){

                                                _emailFocus.unfocus();
                                                _passwordFocus.unfocus();

                                              }
                                          );

                                        }
                                    )
                                )
                            ),
                            SizedBox(
                                height: MediaQuery.sizeOf(context).height * 0.03
                            ),
                            LoadingButton(
                                title: 'Update',
                                btnWidth: MediaQuery.sizeOf(context).width / 1.1,
                                btnHeight: MediaQuery.sizeOf(context).height * 0.066,
                                loading: state is UpdateEmployeeLoadingState ? true : false,
                                onPressed: () async{

                                  if(FormValidation.isEmpty(_name.text) || FormValidation.isEmpty(_email.text) || FormValidation.isEmpty(_password.text) || FormValidation.isEmpty(_confirmPassword.text)){

                                    Utils.toastMessage(
                                        message: 'Please fill all fields',
                                        bgColor: AppColors.errorBgColor
                                    );

                                  }else if(_password.text != _confirmPassword.text){

                                    Utils.toastMessage(
                                        message: "Passwords didn't match",
                                        bgColor: AppColors.errorBgColor
                                    );

                                  }else{

                                    final File file = await Utils.fileFromImageUrl('${ApiUrls.imageUrl}${widget.data.image}');

                                    final UpdateEmployeeModel data = UpdateEmployeeModel(
                                      id: widget.data.id!.toInt(),
                                        name: _name.text,
                                        email: _email.text,
                                        password: _password.text,
                                        type: 'employee',
                                        image: await MultipartFile.fromFile(_employeeBloc.selectedImage == '' ? file.path : _employeeBloc.selectedImage)
                                    );

                                    _employeeBloc.add(UpdateEmployeeEvent(
                                        data: data.toJson()
                                    ));

                                  }

                                }
                            ),
                            SizedBox(
                                height: MediaQuery.sizeOf(context).height * 0.03
                            ),
                            LoadingButton(
                                title: 'Delete Employee',
                                btnWidth: MediaQuery.sizeOf(context).width / 1.1,
                                btnHeight: MediaQuery.sizeOf(context).height * 0.066,
                                bgColor: AppColors.deleteBtnBgColor,
                                onPressed: () {

                                  showDialog(
                                      context: context,
                                      builder: (BuildContext context) {

                                        return StatefulBuilder(
                                            builder: (BuildContext context, StateSetter setState) {

                                              return AlertDialog(
                                                  title: Text(
                                                      'Are you sure you want to delete employee?',
                                                      textAlign: TextAlign.center,
                                                      style: GoogleFonts.inter(
                                                          fontWeight: FontWeight.w500,
                                                          fontSize: 12.sp
                                                      )
                                                  ),
                                                  content: Row(
                                                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                      children: <Widget>[
                                                        LoadingButton(
                                                            title: 'Delete',
                                                            btnWidth: MediaQuery.sizeOf(context).width / 3.5,
                                                            btnHeight: MediaQuery.sizeOf(context).height * 0.045,
                                                            loading: state is DeleteEmployeeLoadingState ? true : false,
                                                            bgColor: AppColors.deleteBtnBgColor,
                                                            onPressed: ()=> _employeeBloc.add(
                                                                DeleteEmployeeEvent(
                                                                    id: widget.data.id.toString()
                                                                )
                                                            )
                                                        ),
                                                        // Spacer(),
                                                        LoadingButton(
                                                            title: 'Close',
                                                            btnWidth: MediaQuery.sizeOf(context).width / 3.5,
                                                            btnHeight: MediaQuery.sizeOf(context).height * 0.045,
                                                            onPressed: ()=> Navigator.pop(context)
                                                        )
                                                      ]
                                                  )
                                              );

                                            }
                                        );

                                      }
                                  );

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

        }
    );

  }

}