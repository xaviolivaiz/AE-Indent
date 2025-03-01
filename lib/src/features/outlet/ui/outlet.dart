import 'package:ae_indent/src/features/outlet/bloc/outlet_bloc.dart';
import 'package:ae_indent/src/features/outlet/bloc/outlet_event.dart';
import 'package:ae_indent/src/features/outlet/bloc/outlet_state.dart';
import 'package:ae_indent/src/models/api_models/employee_data_model.dart' as emp_data;
import 'package:ae_indent/src/models/api_models/outlets_data_model.dart';
import 'package:ae_indent/src/res/colors/app_colors.dart';
import 'package:ae_indent/src/res/components/appbar_widgets.dart';
import 'package:ae_indent/src/utils/routes/routes_name.dart';
import 'package:ae_indent/src/utils/utils.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';

class Outlet extends StatefulWidget {

  final emp_data.Data data;

  const Outlet({super.key, required this.data});

  @override
  State<Outlet> createState() => _OutletState();
}

class _OutletState extends State<Outlet> {

  final AppbarWidgets _appbarWidgets = AppbarWidgets();
  final OutletBloc _outletBloc = OutletBloc();

  @override
  void initState() {

    super.initState();
    _outletBloc.add(OutletInitialFetchEvent());

  }

  @override
  Widget build(BuildContext context) {

    return PopScope(
      onPopInvoked: (bool val)=> Navigator.pushNamed(context, RoutesName.adminDashboardActivity, arguments: widget.data),
      child: Scaffold(
        appBar: AppBar(
            leading: _appbarWidgets.leadingBackButton(
                onPressed: ()=> Navigator.pushNamed(context, RoutesName.adminHomeActivity, arguments: widget.data)
            ),
            title: _appbarWidgets.appbarTitle(
                title: 'Add Outlet'
            ),
            centerTitle: true,
            forceMaterialTransparency: true
        ),
        body: BlocConsumer<OutletBloc,OutletState>(
            bloc: _outletBloc,
            listenWhen: (OutletState previous, OutletState current) => current is OutletActionState,
            buildWhen: (OutletState previous, OutletState current) => current is !OutletActionState,
            listener: (BuildContext context, OutletState state){

              if(state is SuccessNavigationState){

                Navigator.pushNamed(context, RoutesName.outletActivity, arguments: widget.data);

              }

              if(state is FailureToastState){

                Utils.flushBarMessage(
                    title: 'Error',
                    message: state.message,
                    context: context,
                    bgColor: AppColors.errorBgColor
                );

              }

            },
            builder: (BuildContext context, OutletState state){

              switch(state.runtimeType){

                case OutletLoadingState:
                  return const Center(
                      child: CircularProgressIndicator()
                  );

                case OutletSuccessState:
                  final OutletSuccessState successState = state as OutletSuccessState;
                  return ListView.builder(
                      padding: EdgeInsets.symmetric(
                          horizontal: MediaQuery.sizeOf(context).width * 0.05,
                          vertical: MediaQuery.sizeOf(context).height * 0.013
                      ),
                      itemCount: successState.items.data!.length,
                      itemBuilder: (BuildContext context, int index){

                        final Data listValue = successState.items.data![index];

                        return Padding(
                            padding: EdgeInsets.symmetric(
                                vertical: MediaQuery.sizeOf(context).height * 0.013
                            ),
                            child: ListTile(
                                onTap: ()=> Navigator.pushNamed(context, RoutesName.outletDetailActivity, arguments: listValue),
                                tileColor: AppColors.outletBgColor,
                                title: Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: <Widget>[
                                      Text(
                                          listValue.name.toString(),
                                          style: GoogleFonts.inter(
                                              fontSize: 12.sp,
                                              fontWeight: FontWeight.w400,
                                              color: AppColors.blackColor
                                          )
                                      ),
                                      Text(
                                          listValue.storeId.toString(),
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
                                          listValue.location.toString(),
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
                  );

                case OutletErrorState:
                  return const Center(
                      child: Text(
                          'something went wrong'
                      )
                  );

                default:
                  return Container();

              }

            }
        ),
          floatingActionButton: FloatingActionButton(
              elevation: 0,
              backgroundColor: Colors.transparent,
              shape: const CircleBorder(),
              onPressed: ()=> Navigator.pushNamed(context, RoutesName.addOutletActivity, arguments: RoutesName.outletActivity),
              child: SvgPicture.asset(
                  'assets/images/ic_add.svg'
              )
          )
      ),
    );

  }

}