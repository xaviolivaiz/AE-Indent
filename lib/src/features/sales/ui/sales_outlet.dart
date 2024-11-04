import 'package:ae_indent/src/features/outlet/bloc/outlet_bloc.dart';
import 'package:ae_indent/src/features/outlet/bloc/outlet_event.dart';
import 'package:ae_indent/src/features/outlet/bloc/outlet_state.dart';
import 'package:ae_indent/src/res/colors/app_colors.dart';
import 'package:ae_indent/src/res/components/appbar_widgets.dart';
import 'package:ae_indent/src/utils/routes/routes_name.dart';
import 'package:ae_indent/src/utils/utils.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:google_fonts/google_fonts.dart';

class SalesOutlet extends StatefulWidget {

  final String date;
  final String shift;

  const SalesOutlet({super.key, required this.date, required this.shift});

  @override
  State<SalesOutlet> createState() => _SalesOutletState();
}

class _SalesOutletState extends State<SalesOutlet> {

  final AppbarWidgets _appbarWidgets = AppbarWidgets();
  final OutletBloc _outletBloc = OutletBloc();

  @override
  void initState() {

    super.initState();
    _outletBloc.add(OutletInitialFetchEvent());

  }

  @override
  Widget build(BuildContext context) {

    final double screenHeight = Utils.getActivityScreenHeight(context);
    final double screenWidth = Utils.getActivityScreenWidth(context);

    return PopScope(
      onPopInvoked: (bool val)=> Navigator.pushNamed(context, RoutesName.salesShiftActivity, arguments: <String>[widget.date, widget.shift]),
      child: Scaffold(
          appBar: AppBar(
              leading: _appbarWidgets.leadingBackButton(
                  onPressed: ()=> Navigator.pushNamed(context, RoutesName.salesShiftActivity, arguments: <String>[widget.date, widget.shift])
              ),
              title: _appbarWidgets.appbarTitle(
                  title: 'Sales'
              ),
              centerTitle: true,
              forceMaterialTransparency: true
          ),
          body: BlocConsumer<OutletBloc,OutletState>(
              bloc: _outletBloc,
              listener: (BuildContext context, OutletState state){},
              builder: (BuildContext context, OutletState state){

                switch(state.runtimeType){

                  case OutletLoadingState:
                    return const Center(
                        child: CircularProgressIndicator()
                    );

                  case OutletSuccessState:
                    final OutletSuccessState successState = state as OutletSuccessState;
                    return Padding(
                        padding: EdgeInsets.symmetric(
                            horizontal: screenWidth * 0.05,
                            vertical: screenHeight * 0.013
                        ),
                        child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: <Widget>[
                              Text(
                                  'Store Name',
                                  style: GoogleFonts.inter(
                                      fontSize: 12.sp,
                                      fontWeight: FontWeight.w400,
                                      color: AppColors.blackColor.withOpacity(0.5)
                                  )
                              ),
                              ListView.builder(
                                  shrinkWrap: true,
                                  padding: EdgeInsets.symmetric(
                                      vertical: screenHeight * 0.013
                                  ),
                                  itemCount: successState.items.data!.length,
                                  itemBuilder: (BuildContext context, int index){

                                    return Padding(
                                        padding: EdgeInsets.symmetric(
                                            vertical: screenHeight * 0.013
                                        ),
                                        child: ListTile(
                                            onTap: ()=> Navigator.pushNamed(context, RoutesName.salesProductActivity, arguments: <dynamic>[widget.date, widget.shift, successState.items.data![index]]),
                                            tileColor: AppColors.outletBgColor,
                                            // leading: const Icon(
                                            //   Icons.info_outlined,
                                            //   color: AppColors.primaryColor
                                            // ),
                                            title: Row(
                                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                children: <Widget>[
                                                  Text(
                                                      successState.items.data![index].name.toString(),
                                                      style: GoogleFonts.inter(
                                                          fontSize: 12.sp,
                                                          fontWeight: FontWeight.w400,
                                                          color: AppColors.blackColor
                                                      )
                                                  ),
                                                  Text(
                                                      successState.items.data![index].storeId.toString(),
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
                                                      successState.items.data![index].location.toString(),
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
                            ]
                        )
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
          )
      )
    );

  }

}