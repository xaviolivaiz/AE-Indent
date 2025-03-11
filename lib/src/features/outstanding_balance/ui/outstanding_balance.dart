import 'package:ae_indent/src/features/auth/bloc/auth_bloc.dart';
import 'package:ae_indent/src/features/auth/bloc/auth_event.dart';
import 'package:ae_indent/src/features/auth/bloc/auth_state.dart';
import 'package:ae_indent/src/features/sales/bloc/sales_bloc.dart';
import 'package:ae_indent/src/features/sales/bloc/sales_event.dart';
import 'package:ae_indent/src/features/sales/bloc/sales_state.dart';
import 'package:ae_indent/src/models/api_models/employee_data_model.dart';
import 'package:ae_indent/src/res/colors/app_colors.dart';
import 'package:ae_indent/src/res/components/appbar_widgets.dart';
import 'package:ae_indent/src/utils/date_format.dart';
import 'package:ae_indent/src/utils/extensions.dart';
import 'package:ae_indent/src/utils/routes/routes_name.dart';
import 'package:animated_toggle_switch/animated_toggle_switch.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:google_fonts/google_fonts.dart';

class OutstandingBalance extends StatefulWidget {

  final Data empData;

  const OutstandingBalance({super.key, required this.empData});

  @override
  State<OutstandingBalance> createState() => _OutstandingBalanceState();
}

class _OutstandingBalanceState extends State<OutstandingBalance> {

  final AppbarWidgets _appbarWidgets = AppbarWidgets();
  int _firstSwitchValue = 1;
  final SalesBloc _salesBloc = SalesBloc();
  final AuthBloc _authBloc = AuthBloc();

  @override
  void initState() {

    super.initState();

    _authBloc.add(FetchSavedUsersEvent());

    _salesBloc.add(SalesFilteredProductEvent(
        data: <String, String>{
          'date' : DateFormat.changeDateFormat(DateTime.now().toString().split(' ').first),
          'shift' : '1',
          'emp_id' : widget.empData.empId.toString()
        }
    ));

  }

  @override
  Widget build(BuildContext context) {

    return BlocConsumer<AuthBloc,AuthState>(
        bloc: _authBloc,
        listenWhen: (AuthState previous, AuthState current) => current is AuthActionState,
        buildWhen: (AuthState previous, AuthState current) => current is !AuthActionState,
        listener: (BuildContext context, AuthState state){

          if(state is LogoutSuccessNavigationState){

            Navigator.pushNamed(context, RoutesName.loginActivity);

          }

        },
        builder: (BuildContext context, AuthState state){

          switch(state.runtimeType){

            case FetchingSavedUsersState:
              return const Scaffold(
                  backgroundColor: AppColors.whiteColor,
                  body: CircularProgressIndicator()
              );

            case FetchedSavedUsersState:

              final FetchedSavedUsersState authSuccessData = state as FetchedSavedUsersState;

              return PopScope(
                  canPop: false,
                  onPopInvoked: (bool val){

                    if(authSuccessData.items.type.toString().toLowerCase() == 'employee'){

                      Navigator.pushNamed(context, RoutesName.employeeHomeActivity);

                    }else{

                      Navigator.pushNamed(context, RoutesName.adminHomeActivity, arguments: authSuccessData.items.empId.toString());

                    }

                  },
                  child: BlocConsumer<SalesBloc,SalesState>(
                      bloc: _salesBloc,
                      listener: (BuildContext context, SalesState state){},
                      builder: (BuildContext context, SalesState state){

                        switch(state.runtimeType){

                          case SalesFilteredProductLoadingState:
                            return const Scaffold(
                                backgroundColor: AppColors.whiteColor,
                                body: Center(
                                    child: CircularProgressIndicator()
                                )
                            );

                          case SalesFilteredProductSuccessState:

                            final SalesFilteredProductSuccessState successState = state as SalesFilteredProductSuccessState;

                            return Scaffold(
                                backgroundColor: AppColors.whiteColor,
                                appBar: AppBar(
                                    leading: _appbarWidgets.leadingBackButton(
                                        onPressed: (){

                                          if(authSuccessData.items.type.toString().toLowerCase() == 'employee'){

                                            Navigator.pushNamed(context, RoutesName.employeeHomeActivity);

                                          }else{

                                            Navigator.pushNamed(context, RoutesName.adminHomeActivity, arguments: authSuccessData.items.empId.toString());

                                          }

                                        }
                                    ),
                                    title: _appbarWidgets.appbarTitle(
                                        title: 'Outstanding Balance'
                                    ),
                                    centerTitle: true,
                                    forceMaterialTransparency: true
                                ),
                                body: Padding(
                                    padding: EdgeInsets.symmetric(
                                        horizontal: MediaQuery.sizeOf(context).width * 0.05,
                                        vertical: MediaQuery.sizeOf(context).height * 0.033
                                    ),
                                    child: Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: <Widget>[
                                          Container(
                                              decoration: BoxDecoration(
                                                  color: AppColors.whiteColor,
                                                  borderRadius: BorderRadius.circular(16),
                                                  border: Border.all(
                                                      color: AppColors.blackColor.withOpacity(0.3)
                                                  ),
                                                  boxShadow: <BoxShadow>[
                                                    BoxShadow(
                                                        color: AppColors.blackColor.withOpacity(0.3),
                                                        offset: const Offset(0, 1),
                                                        blurRadius: 3
                                                    )
                                                  ]
                                              ),
                                              width: double.infinity,
                                              margin: EdgeInsets.symmetric(
                                                  vertical: MediaQuery.sizeOf(context).height * 0.03
                                              ),
                                              padding: EdgeInsets.symmetric(
                                                  horizontal: MediaQuery.sizeOf(context).width * 0.03,
                                                  vertical: MediaQuery.sizeOf(context).height * 0.018
                                              ),
                                              child: Column(
                                                  crossAxisAlignment: CrossAxisAlignment.start,
                                                  children: <Widget>[
                                                    Row(
                                                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                        children: <Widget>[
                                                          Text(
                                                              'Overall Outstanding',
                                                              style: GoogleFonts.inter(
                                                                  fontSize: 14.sp,
                                                                  fontWeight: FontWeight.w500,
                                                                  color: AppColors.blackColor
                                                              )
                                                          ),
                                                          Container(
                                                              decoration: BoxDecoration(
                                                                  color: AppColors.primaryColor,
                                                                  borderRadius: BorderRadius.circular(18)
                                                              ),
                                                              padding: EdgeInsets.symmetric(
                                                                  horizontal: MediaQuery.sizeOf(context).width * 0.022,
                                                                  vertical: MediaQuery.sizeOf(context).height * 0.008
                                                              ),
                                                              child: InkWell(
                                                                  onTap: () async{

                                                                    final DateTime? pickedDate = await showDatePicker(
                                                                        context: context,
                                                                        initialDate: DateTime.now(),
                                                                        firstDate: DateTime(2023),
                                                                        lastDate: DateTime(2222)
                                                                    );

                                                                    if(pickedDate != null) {

                                                                      _salesBloc.add(SalesFilteredProductEvent(
                                                                          data: <String, String>{
                                                                            'date' : DateFormat.changeDateFormat(pickedDate.toString().split(' ').first),
                                                                            'shift' : _firstSwitchValue.toString(),
                                                                            'emp_id' : widget.empData.empId.toString()
                                                                          }
                                                                      ));

                                                                    }

                                                                  },
                                                                  child: Row(
                                                                      children: <Widget>[
                                                                        Text(
                                                                            'Select Date',
                                                                            style: GoogleFonts.inter(
                                                                                fontSize: 10.sp,
                                                                                fontWeight: FontWeight.w500,
                                                                                color: AppColors.whiteColor
                                                                            )
                                                                        ),
                                                                        SizedBox(
                                                                            width: MediaQuery.sizeOf(context).width * 0.01
                                                                        ),
                                                                        Icon(
                                                                            Icons.calendar_month,
                                                                            color: AppColors.whiteColor,
                                                                            size: MediaQuery.sizeOf(context).height * 0.02
                                                                        )
                                                                      ]
                                                                  )
                                                              )
                                                          )
                                                        ]
                                                    ),
                                                    SizedBox(
                                                        height: MediaQuery.sizeOf(context).height * 0.007
                                                    ),
                                                    Text(
                                                        _salesBloc.balance.inRupeesFormat(),
                                                        style: GoogleFonts.inter(
                                                            fontSize: 36.sp,
                                                            fontWeight: FontWeight.w700,
                                                            color: AppColors.primaryColor
                                                        )
                                                    ),
                                                    SizedBox(
                                                        height: MediaQuery.sizeOf(context).height * 0.007
                                                    ),
                                                    AnimatedToggleSwitch<int>.size(
                                                        borderWidth: 1,
                                                        indicatorSize: Size.fromWidth(MediaQuery.sizeOf(context).width * 0.16),
                                                        height: MediaQuery.sizeOf(context).height * 0.033,
                                                        current: _firstSwitchValue,
                                                        style: ToggleStyle(
                                                            borderColor: AppColors.blackColor.withOpacity(0.2),
                                                            indicatorColor: AppColors.primaryColor,
                                                            backgroundColor: AppColors.whiteColor
                                                        ),
                                                        customIconBuilder: (BuildContext context, StyledToggleProperties<int> local, GlobalToggleProperties<int> global){

                                                          return Container(
                                                              padding: EdgeInsets.symmetric(
                                                                  horizontal: MediaQuery.sizeOf(context).width * 0.01
                                                              ),
                                                              child: Text(
                                                                  'Shift ${local.index + 1}',
                                                                  style: GoogleFonts.inter(
                                                                      fontSize: local.index == global.currentIndex ? 9.sp : 11.sp,
                                                                      fontWeight: FontWeight.w400,
                                                                      color: local.index == global.currentIndex ? AppColors.whiteColor : AppColors.blackColor
                                                                  )
                                                              )
                                                          );

                                                        },
                                                        values: const <int>[1,2],
                                                        onChanged: (int val){

                                                          setState(() {

                                                            _firstSwitchValue = val;

                                                          });

                                                          _salesBloc.add(SalesFilteredProductEvent(
                                                              data: <String, String>{
                                                                'date' : DateFormat.changeDateFormat(DateTime.now().toString().split(' ').first),
                                                                'shift' : val.toString(),
                                                                'emp_id' : widget.empData.empId.toString()
                                                              }
                                                          ));

                                                        }
                                                    )
                                                  ]
                                              )
                                          ),
                                          Text(
                                              'By Store',
                                              style: GoogleFonts.inter(
                                                  fontSize: 12.sp,
                                                  fontWeight: FontWeight.w400,
                                                  color: AppColors.blackColor.withOpacity(0.5)
                                              )
                                          ),
                                          Expanded(
                                              child: ListView.builder(
                                                  shrinkWrap: true,
                                                  padding: EdgeInsets.symmetric(
                                                      vertical: MediaQuery.sizeOf(context).height * 0.022
                                                  ),
                                                  itemCount: successState.items.data!.length,
                                                  itemBuilder: (BuildContext context, int index){

                                                    return Padding(
                                                        padding: EdgeInsets.symmetric(
                                                            vertical: MediaQuery.sizeOf(context).height * 0.013
                                                        ),
                                                        child: ListTile(
                                                            onTap: ()=> Navigator.pushNamed(context, RoutesName.outstandingBalanceDetailActivity, arguments: <dynamic>[successState.items.data![index], widget.empData.empId.toString()]),
                                                            tileColor: AppColors.outletBgColor,
                                                            title: Row(
                                                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                                children: <Widget>[
                                                                  Text(
                                                                      successState.items.data![index].outletName.toString(),
                                                                      style: GoogleFonts.inter(
                                                                          fontSize: 12.sp,
                                                                          fontWeight: FontWeight.w400,
                                                                          color: AppColors.blackColor
                                                                      )
                                                                  ),
                                                                  Text(
                                                                      successState.items.data![index].outletStoreId.toString(),
                                                                      style: GoogleFonts.inter(
                                                                          fontSize: 12.sp,
                                                                          fontWeight: FontWeight.w400,
                                                                          color: AppColors.blackColor.withOpacity(0.6)
                                                                      )
                                                                  )
                                                                ]
                                                            ),
                                                            subtitle: Row(
                                                                children: <Widget>[
                                                                  SvgPicture.asset(
                                                                      'assets/images/location_navigator.svg'
                                                                  ),
                                                                  Text(
                                                                      successState.items.data![index].outletLocation.toString(),
                                                                      style: GoogleFonts.inter(
                                                                          fontSize: 11.sp,
                                                                          fontWeight: FontWeight.w400,
                                                                          color: AppColors.primaryColor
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
                            );

                          case SalesFilteredProductErrorState:
                            return const Scaffold(
                                backgroundColor: AppColors.whiteColor,
                                body: Center(
                                    child: Text(
                                        'something went wrong'
                                    )
                                )
                            );

                          case SalesFilteredProductFetchState:
                            return const Scaffold(
                                backgroundColor: AppColors.whiteColor,
                                body: Center(
                                    child: CircularProgressIndicator(
                                        color: AppColors.primaryColor
                                    )
                                )
                            );

                          default:
                            return Container();

                        }

                      }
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
    );

  }

}