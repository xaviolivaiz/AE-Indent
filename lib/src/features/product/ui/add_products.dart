import 'package:ae_indent/l10n/app_localization.dart';
import 'package:ae_indent/src/features/auth/bloc/auth_bloc.dart';
import 'package:ae_indent/src/features/auth/bloc/auth_event.dart';
import 'package:ae_indent/src/features/auth/bloc/auth_state.dart';
import 'package:ae_indent/src/features/product/bloc/product_bloc.dart';
import 'package:ae_indent/src/features/product/bloc/product_event.dart';
import 'package:ae_indent/src/features/product/bloc/product_state.dart';
import 'package:ae_indent/src/models/api_models/add_product_model.dart';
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
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:image_picker/image_picker.dart';

class AddProducts extends StatefulWidget {

  const AddProducts({super.key});

  @override
  State<AddProducts> createState() => _AddProductsState();
}

class _AddProductsState extends State<AddProducts> {

  final AppbarWidgets _appbarWidgets = AppbarWidgets();
  final TextEditingController _productName = TextEditingController();
  final TextEditingController _price = TextEditingController();
  final FocusNode _productNameFocus = FocusNode();
  final FocusNode _priceFocus = FocusNode();
  final ImagePicker _imagePicker = ImagePicker();
  final ProductBloc _productBloc = ProductBloc();
  final TextEditingController _category = TextEditingController();
  final FocusNode _categoryFocus = FocusNode();
  final AuthBloc _authBloc = AuthBloc();

  Future<void> _selectImages() async{

    final XFile? selectedImage = await _imagePicker.pickImage(
        source: ImageSource.gallery
    );

    if(selectedImage != null){

      _productBloc.add(PickImageEvent(
          image: selectedImage.path
      ));

    }

  }

  Future<void> _pickImageFromCamera() async{

    final XFile? image = await _imagePicker.pickImage(
        source: ImageSource.camera
    );

    if(image != null){

      _productBloc.add(PickImageEvent(
          image: image.path
      ));

    }

  }

  @override
  void initState() {

    super.initState();

    _authBloc.add(FetchSavedUsersEvent());

  }

  @override
  void dispose() {

    super.dispose();
    _productName.dispose();
    _price.dispose();
    _productNameFocus.dispose();
    _priceFocus.dispose();
    _category.dispose();
    _categoryFocus.dispose();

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
        onPopInvokedWithResult: (bool val, Object? res)=> Navigator.pushNamed(context, RoutesName.productsActivity),
      child: BlocConsumer<AuthBloc,AuthState>(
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
                return const Scaffold(
                    backgroundColor: AppColors.whiteColor,
                    body: CircularProgressIndicator()
                );

              case FetchedSavedUsersState:

                final FetchedSavedUsersState authSuccessData = authState as FetchedSavedUsersState;

                return BlocConsumer<ProductBloc,ProductState>(
                    bloc: _productBloc,
                    listenWhen: (ProductState previous, ProductState current) => current is ProductActionState,
                    buildWhen: (ProductState previous, ProductState current) => current is !ProductActionState,
                    listener: (BuildContext context , ProductState state){

                      if(state is SuccessNavigationState){

                        Navigator.pushNamed(context, RoutesName.addProductResponseActivity);

                      }

                      if(state is FailureToastState){

                        Utils.flushBarMessage(
                            title: AppLocalizations.of(context)!.error,
                            message: state.message,
                            context: context,
                            bgColor: AppColors.errorBgColor
                        );

                      }

                    },
                    builder: (BuildContext context, ProductState state){

                      return Scaffold(
                          appBar: AppBar(
                              leading: _appbarWidgets.leadingBackButton(
                                  onPressed: ()=> Navigator.pushNamed(context, RoutesName.productsActivity)
                              ),
                              title: _appbarWidgets.appbarTitle(
                                  title: AppLocalizations.of(context)!.addProduct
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
                                            height: MediaQuery.sizeOf(context).height * 0.015
                                        ),
                                        AuthWidgets.fullWidthTextField(
                                            context: context,
                                            textColor: AppColors.blackColor,
                                            textWeight: FontWeight.w500,
                                            label: AppLocalizations.of(context)!.productName,
                                            height: MediaQuery.sizeOf(context).height * 0.15,
                                            child: SizedBox(
                                                height: MediaQuery.sizeOf(context).height * 0.066,
                                                child: TextFormField(
                                                    focusNode: _productNameFocus,
                                                    keyboardType: TextInputType.text,
                                                    controller: _productName,
                                                    textInputAction: TextInputAction.next,
                                                    decoration: InputDecoration(
                                                        hintText: AppLocalizations.of(context)!.enterHere,
                                                        hintStyle: GoogleFonts.inter(
                                                            color: AppColors.blackColor.withOpacity(0.5),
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
                                                          currentFocus: _productNameFocus,
                                                          nextFocus: _priceFocus
                                                      );

                                                    }
                                                )
                                            )
                                        ),
                                        AuthWidgets.fullWidthTextField(
                                            context: context,
                                            textColor: AppColors.blackColor,
                                            textWeight: FontWeight.w500,
                                            label: AppLocalizations.of(context)!.productCategory,
                                            height: MediaQuery.sizeOf(context).height * 0.15,
                                            child: SizedBox(
                                                height: MediaQuery.sizeOf(context).height * 0.066,
                                                child: TextFormField(
                                                    focusNode: _categoryFocus,
                                                    keyboardType: TextInputType.text,
                                                    controller: _category,
                                                    textInputAction: TextInputAction.next,
                                                    decoration: InputDecoration(
                                                        hintText: AppLocalizations.of(context)!.enterHere,
                                                        hintStyle: GoogleFonts.inter(
                                                            color: AppColors.blackColor.withOpacity(0.5),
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
                                                          currentFocus: _productNameFocus,
                                                          nextFocus: _priceFocus
                                                      );

                                                    }
                                                )
                                            )
                                        ),
                                        Row(
                                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                            children: <Widget>[
                                              Column(
                                                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                                                  crossAxisAlignment: CrossAxisAlignment.start,
                                                  children: <Widget>[
                                                    Padding(
                                                        padding: EdgeInsets.symmetric(
                                                            vertical: MediaQuery.sizeOf(context).height * 0.025
                                                        ),
                                                        child: Text(
                                                            AppLocalizations.of(context)!.price,
                                                            style: GoogleFonts.inter(
                                                                color: AppColors.blackColor,
                                                                fontWeight: FontWeight.w500,
                                                                fontSize: 12.sp
                                                            )
                                                        )
                                                    ),
                                                    SizedBox(
                                                        height: MediaQuery.sizeOf(context).height * 0.066,
                                                        width: MediaQuery.sizeOf(context).width / 2.5,
                                                        child: TextFormField(
                                                            focusNode: _priceFocus,
                                                            keyboardType: TextInputType.number,
                                                            controller: _price,
                                                            textInputAction: TextInputAction.next,
                                                            inputFormatters: <TextInputFormatter>[
                                                              FormValidation.allowedIntegers
                                                            ],
                                                            decoration: InputDecoration(
                                                                hintText: AppLocalizations.of(context)!.enterHere,
                                                                hintStyle: GoogleFonts.inter(
                                                                    color: AppColors.blackColor.withOpacity(0.5),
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
                                                                  currentFocus: _productNameFocus,
                                                                  nextFocus: _priceFocus
                                                              );

                                                            }
                                                        )
                                                    )
                                                  ]
                                              ),
                                              Column(
                                                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                                                  crossAxisAlignment: CrossAxisAlignment.start,
                                                  children: <Widget>[
                                                    Padding(
                                                        padding: EdgeInsets.symmetric(
                                                            vertical: MediaQuery.sizeOf(context).height * 0.025
                                                        ),
                                                        child: Text(
                                                            AppLocalizations.of(context)!.details,
                                                            style: GoogleFonts.inter(
                                                                color: AppColors.blackColor,
                                                                fontWeight: FontWeight.w500,
                                                                fontSize: 12.sp
                                                            )
                                                        )
                                                    ),
                                                    Container(
                                                        height: MediaQuery.sizeOf(context).height * 0.066,
                                                        width: MediaQuery.sizeOf(context).width / 2.5,
                                                        alignment: Alignment.center,
                                                        padding: EdgeInsets.symmetric(
                                                            horizontal: MediaQuery.sizeOf(context).width * 0.03
                                                        ),
                                                        decoration: BoxDecoration(
                                                            borderRadius: const BorderRadius.all(
                                                                Radius.circular(8)
                                                            ),
                                                            border: Border.all(
                                                                color: AppColors.outlineBorderColor,
                                                                width: 1.3
                                                            )
                                                        ),
                                                        child: DropdownButton<String>(
                                                            borderRadius: BorderRadius.circular(8),
                                                            underline: const SizedBox(),
                                                            value: _productBloc.switchValue,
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
                                                                AppLocalizations.of(context)!.details,
                                                                style: TextStyle(
                                                                    fontWeight: FontWeight.w400,
                                                                    fontSize: 12.00.sp,
                                                                    color: AppColors.blackColor
                                                                )
                                                            ),
                                                            items: _productBloc.ddList.map<DropdownMenuItem<String>>((String val){

                                                              return DropdownMenuItem<String>(
                                                                  value: val,
                                                                  child: Text(
                                                                      val
                                                                  )
                                                              );

                                                            }).toList(),
                                                            onChanged: (String? val)=> _productBloc.add(SwitchedEvent(
                                                                value: val.toString()
                                                            ))
                                                        )
                                                    )
                                                  ]
                                              )
                                            ]
                                        ),
                                        SizedBox(
                                            height: MediaQuery.sizeOf(context).height * 0.033
                                        ),
                                        InkWell(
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
                                                                      AppLocalizations.of(context)!.selectImageFrom,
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
                                                      _productBloc.selectedImage == '' ?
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
                                                          _productBloc.selectedImage != '' ?
                                                          AppLocalizations.of(context)!.imageSelected : AppLocalizations.of(context)!.uploadProfilePicture,
                                                          style: GoogleFonts.inter(
                                                              color: _productBloc.selectedImage == '' ? AppColors.blackColor : AppColors.greenColor,
                                                              fontWeight: FontWeight.w500,
                                                              fontSize: 13.sp
                                                          )
                                                      )
                                                    ]
                                                )
                                            )
                                        )
                                      ]
                                  )
                              )
                          ),
                          bottomNavigationBar: BottomAppBar(
                              color: Colors.transparent,
                              child: LoadingButton(
                                  title: AppLocalizations.of(context)!.addProduct,
                                  btnWidth: MediaQuery.sizeOf(context).width / 1.1,
                                  btnHeight: MediaQuery.sizeOf(context).height * 0.066,
                                  loading: state is AddProductLoadingState ? true : false,
                                  onPressed: () async{

                                    if(FormValidation.isEmpty(_productName.text) || FormValidation.isEmpty(_price.text) || FormValidation.isEmpty(_productBloc.selectedImage) || FormValidation.isEmpty(_category.text)){

                                      Utils.toastMessage(
                                          message: AppLocalizations.of(context)!.fillAllTheFields,
                                          bgColor: AppColors.errorBgColor
                                      );

                                    }else{

                                      final Map<String,dynamic> data = AddProductModel(
                                          name: _productName.text,
                                          price: _price.text,
                                          details: '1 ${_productBloc.switchValue}',
                                          image: await MultipartFile.fromFile(_productBloc.selectedImage),
                                          category: _category.text,
                                          quantity: '1',
                                          ownerId: authSuccessData.items.empId.toString()
                                      ).toJson();

                                      _productBloc.add(
                                          AddProductEvent(
                                              data: data
                                          )
                                      );

                                    }

                                  }
                              )
                          )
                      );

                    }
                );

              case FetchSavedUsersErrorState:
                return const Scaffold(
                    backgroundColor: AppColors.whiteColor,
                    body: CircularProgressIndicator()
                );

              default:
                return const Scaffold(
                    backgroundColor: AppColors.whiteColor,
                    body: CircularProgressIndicator()
                );

            }

          }
      )
    );

  }

}