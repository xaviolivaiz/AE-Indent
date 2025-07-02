import 'package:ae_indent/l10n/app_localization.dart';
import 'package:ae_indent/src/features/auth/bloc/auth_bloc.dart';
import 'package:ae_indent/src/features/auth/bloc/auth_event.dart';
import 'package:ae_indent/src/features/auth/bloc/auth_state.dart';
import 'package:ae_indent/src/features/outlet/bloc/outlet_bloc.dart';
import 'package:ae_indent/src/features/outlet/bloc/outlet_event.dart';
import 'package:ae_indent/src/features/outlet/bloc/outlet_state.dart';
import 'package:ae_indent/src/models/api_models/outlets_data_model.dart';
import 'package:ae_indent/src/models/api_models/update_outlet_model.dart';
import 'package:ae_indent/src/res/colors/app_colors.dart';
import 'package:ae_indent/src/res/components/appbar_widgets.dart';
import 'package:ae_indent/src/res/components/auth/auth_widgets.dart';
import 'package:ae_indent/src/res/components/auth/form_validation.dart';
import 'package:ae_indent/src/res/components/loading_button.dart';
import 'package:ae_indent/src/utils/routes/routes_name.dart';
import 'package:ae_indent/src/utils/utils.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

class UpdateOutlet extends StatefulWidget {

  final Data data;

  const UpdateOutlet({super.key, required this.data});

  @override
  State<UpdateOutlet> createState() => _UpdateOutletState();
}

class _UpdateOutletState extends State<UpdateOutlet> {

  final AppbarWidgets _appbarWidgets = AppbarWidgets();
  final TextEditingController _storeName = TextEditingController();
  final TextEditingController _storeId = TextEditingController();
  final TextEditingController _location = TextEditingController();
  final TextEditingController _phone = TextEditingController();
  final FocusNode _storeNameFocus = FocusNode();
  final FocusNode _storeIdFocus = FocusNode();
  final FocusNode _locationFocus = FocusNode();
  final FocusNode _phoneFocus = FocusNode();
  final OutletBloc _outletBloc = OutletBloc();
  final AuthBloc _authBloc = AuthBloc();

  @override
  void initState() {

    super.initState();

    _authBloc.add(FetchSavedUsersEvent());

    _storeName.text= widget.data.name.toString();
    _storeId.text = widget.data.storeId.toString();
    _location.text = widget.data.location.toString();
    _phone.text = widget.data.number.toString();

  }

  @override
  void dispose() {

    super.dispose();
    _storeName.dispose();
    _storeId.dispose();
    _location.dispose();
    _phone.dispose();
    _storeNameFocus.dispose();
    _storeIdFocus.dispose();
    _locationFocus.dispose();
    _phoneFocus.dispose();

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
        onPopInvokedWithResult: (bool val, Object? res)=> Navigator.pushNamed(context, RoutesName.outletDetailActivity, arguments: widget.data),
        child: BlocBuilder<AuthBloc,AuthState>(
            bloc: _authBloc,
            buildWhen: (AuthState previous, AuthState current) => current is !AuthActionState,
            builder: (BuildContext context, AuthState authState){

              switch(authState.runtimeType){

                case FetchingSavedUsersState:
                  return const Scaffold(
                      backgroundColor: AppColors.whiteColor,
                      body: CircularProgressIndicator()
                  );

                case FetchedSavedUsersState:

                  final FetchedSavedUsersState authSuccessData = authState as FetchedSavedUsersState;

                  return Scaffold(
                      appBar: AppBar(
                          leading: _appbarWidgets.leadingBackButton(
                              onPressed: ()=> Navigator.pushNamed(context, RoutesName.outletDetailActivity, arguments: widget.data)
                          ),
                          title: _appbarWidgets.appbarTitle(
                              title: AppLocalizations.of(context)!.updateOutlet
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
                                  children: <Widget>[
                                    SizedBox(
                                        height: MediaQuery.sizeOf(context).height * 0.015
                                    ),
                                    AuthWidgets.fullWidthTextField(
                                        context: context,
                                        textColor: AppColors.blackColor,
                                        textWeight: FontWeight.w500,
                                        label: AppLocalizations.of(context)!.storeName,
                                        height: MediaQuery.sizeOf(context).height * 0.15,
                                        child: SizedBox(
                                            height: MediaQuery.sizeOf(context).height * 0.066,
                                            child: TextFormField(
                                                focusNode: _storeNameFocus,
                                                keyboardType: TextInputType.text,
                                                controller: _storeName,
                                                readOnly: true,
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
                                                      currentFocus: _storeNameFocus,
                                                      nextFocus: _storeIdFocus
                                                  );

                                                }
                                            )
                                        )
                                    ),
                                    AuthWidgets.fullWidthTextField(
                                        context: context,
                                        textColor: AppColors.blackColor,
                                        textWeight: FontWeight.w500,
                                        label: AppLocalizations.of(context)!.storeID,
                                        height: MediaQuery.sizeOf(context).height * 0.15,
                                        child: SizedBox(
                                            height: MediaQuery.sizeOf(context).height * 0.066,
                                            child: TextFormField(
                                                focusNode: _storeIdFocus,
                                                keyboardType: TextInputType.text,
                                                controller: _storeId,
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
                                                      currentFocus: _storeIdFocus,
                                                      nextFocus: _locationFocus
                                                  );

                                                }
                                            )
                                        )
                                    ),
                                    AuthWidgets.fullWidthTextField(
                                        context: context,
                                        textColor: AppColors.blackColor,
                                        textWeight: FontWeight.w500,
                                        label: AppLocalizations.of(context)!.location,
                                        height: MediaQuery.sizeOf(context).height * 0.15,
                                        child: SizedBox(
                                            height: MediaQuery.sizeOf(context).height * 0.066,
                                            child: TextFormField(
                                                focusNode: _locationFocus,
                                                keyboardType: TextInputType.text,
                                                controller: _location,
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
                                                      currentFocus: _locationFocus,
                                                      nextFocus: _phoneFocus
                                                  );

                                                }
                                            )
                                        )
                                    ),
                                    AuthWidgets.fullWidthTextField(
                                        context: context,
                                        textColor: AppColors.blackColor,
                                        textWeight: FontWeight.w500,
                                        label: AppLocalizations.of(context)!.phoneNumber,
                                        height: MediaQuery.sizeOf(context).height * 0.15,
                                        child: SizedBox(
                                            height: MediaQuery.sizeOf(context).height * 0.066,
                                            child: TextFormField(
                                                focusNode: _phoneFocus,
                                                keyboardType: TextInputType.phone,
                                                controller: _phone,
                                                textInputAction: TextInputAction.done,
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
                                                )
                                            )
                                        )
                                    )
                                  ]
                              )
                          )
                      ),
                      bottomNavigationBar: BottomAppBar(
                          color: Colors.transparent,
                          child: BlocConsumer<OutletBloc,OutletState>(
                              bloc: _outletBloc,
                              listenWhen: (OutletState previous, OutletState current) => current is OutletActionState,
                              buildWhen: (OutletState previous, OutletState current) => current is !OutletActionState,
                              listener: (BuildContext context , OutletState state){

                                if(state is SuccessNavigationState){

                                  Navigator.pushNamed(context, RoutesName.updateOutletResponseActivity);

                                }

                                if(state is FailureToastState){

                                  Utils.flushBarMessage(
                                      title: AppLocalizations.of(context)!.error,
                                      message: AppLocalizations.of(context)!.outletNotUpdated,
                                      context: context,
                                      bgColor: AppColors.errorBgColor
                                  );

                                }

                              },
                              builder: (BuildContext context, OutletState state){

                                return LoadingButton(
                                    loading: state is UpdateOutletLoadingState ? true : false,
                                    title: AppLocalizations.of(context)!.submit,
                                    btnWidth: MediaQuery.sizeOf(context).width / 1.2,
                                    btnHeight: MediaQuery.sizeOf(context).height * 0.07,
                                    onPressed: (){

                                      if(FormValidation.isEmpty(_storeId.text) || FormValidation.isEmpty(_storeName.text) || FormValidation.isEmpty(_phone.text) || FormValidation.isEmpty(_location.text)){

                                        Utils.toastMessage(
                                            message: AppLocalizations.of(context)!.fillAllTheFields,
                                            bgColor: AppColors.errorBgColor
                                        );

                                      }else{

                                        final Map<String,dynamic> data = UpdateOutletModel(
                                          id: widget.data.id!.toInt(),
                                            name: _storeName.text,
                                            number: _phone.text,
                                            location: _location.text,
                                            storeId: _storeId.text,
                                            ownerId: authSuccessData.items.empId.toString()
                                        ).toJson();

                                        _outletBloc.add(
                                            UpdateOutletEvent(
                                                data: data
                                            )
                                        );

                                      }

                                    }
                                );

                              }
                          )
                      )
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