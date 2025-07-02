import 'package:ae_indent/l10n/app_localization.dart';
import 'package:ae_indent/src/features/outlet/bloc/outlet_bloc.dart';
import 'package:ae_indent/src/features/outlet/bloc/outlet_event.dart';
import 'package:ae_indent/src/features/outlet/bloc/outlet_state.dart';
import 'package:ae_indent/src/models/api_models/outlets_data_model.dart';
import 'package:ae_indent/src/res/colors/app_colors.dart';
import 'package:ae_indent/src/res/components/appbar_widgets.dart';
import 'package:ae_indent/src/res/components/loading_button.dart';
import 'package:ae_indent/src/utils/routes/routes_name.dart';
import 'package:ae_indent/src/utils/utils.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:google_fonts/google_fonts.dart';

class OutletDetail extends StatelessWidget {

  final Data data;

  const OutletDetail({super.key, required this.data});

  @override
  Widget build(BuildContext context) {

    final AppbarWidgets appbarWidgets = AppbarWidgets();
    final OutletBloc outletBloc = OutletBloc();

    return PopScope(
        canPop: false,
        onPopInvokedWithResult: (bool val, Object? res)=> Navigator.pushNamed(context, RoutesName.outletActivity),
      child: Scaffold(
        appBar: AppBar(
            leading: appbarWidgets.leadingBackButton(
                onPressed: ()=> Navigator.pushNamed(context, RoutesName.outletActivity)
            ),
            actions: <Widget>[
              InkWell(
                onTap: ()=> Navigator.pushNamed(context, RoutesName.adjustPriceActivity, arguments: data.name),
                child: const FaIcon(
                  FontAwesomeIcons.sliders,
                  color: AppColors.primaryColor
                )
              ),
              SizedBox(
                width: MediaQuery.sizeOf(context).width * 0.05
              )
            ],
            centerTitle: true,
            forceMaterialTransparency: true
        ),
        body: Padding(
          padding: EdgeInsets.symmetric(
              vertical: MediaQuery.sizeOf(context).height * 0.01,
              horizontal: MediaQuery.sizeOf(context).width * 0.05
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              SizedBox(
                  height: MediaQuery.sizeOf(context).height * 0.03
              ),
              ListTile(
                contentPadding: EdgeInsets.zero,
                title: Text(
                    data.name.toString(),
                    style: GoogleFonts.inter(
                        fontSize: 26.sp,
                        fontWeight: FontWeight.w700,
                        color: AppColors.primaryColor
                    )
                ),
                trailing: InkWell(
                    onTap: ()=> Navigator.pushNamed(context, RoutesName.updateOutletActivity, arguments: data),
                    child: const Icon(
                        Icons.edit,
                        color: AppColors.primaryColor
                    )
                )
              ),
              Padding(
                padding: EdgeInsets.symmetric(
                  vertical: MediaQuery.sizeOf(context).height * 0.015
                ),
                child: Divider(
                  color: AppColors.blackColor.withOpacity(0.2)
                )
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: <Widget>[
                  Text(
                      AppLocalizations.of(context)!.storeID,
                      style: GoogleFonts.inter(
                          fontSize: 12.sp,
                          fontWeight: FontWeight.w400,
                          color: AppColors.blackColor
                      )
                  ),
                  Text(
                      data.storeId.toString(),
                      style: GoogleFonts.inter(
                          fontSize: 12.sp,
                          fontWeight: FontWeight.w400,
                          color: AppColors.blackColor
                      )
                  )
                ]
              ),
              SizedBox(
                  height: MediaQuery.sizeOf(context).height * 0.03
              ),
              Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: <Widget>[
                    Text(
                        AppLocalizations.of(context)!.location,
                        style: GoogleFonts.inter(
                            fontSize: 12.sp,
                            fontWeight: FontWeight.w400,
                            color: AppColors.blackColor
                        )
                    ),
                    Row(
                      children: <Widget>[
                        SvgPicture.asset(
                            'assets/images/location_navigator.svg',
                          colorFilter: const ColorFilter.mode(AppColors.blackColor, BlendMode.srcIn)
                        ),
                        Text(
                            data.location.toString(),
                            style: GoogleFonts.inter(
                                fontSize: 12.sp,
                                fontWeight: FontWeight.w400,
                                color: AppColors.blackColor
                            )
                        )
                      ]
                    )
                  ]
              ),
              SizedBox(
                  height: MediaQuery.sizeOf(context).height * 0.03
              ),
              Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: <Widget>[
                    Text(
                        AppLocalizations.of(context)!.phoneNumber,
                        style: GoogleFonts.inter(
                            fontSize: 12.sp,
                            fontWeight: FontWeight.w400,
                            color: AppColors.blackColor
                        )
                    ),
                    Text(
                        data.number.toString(),
                        style: GoogleFonts.inter(
                            fontSize: 12.sp,
                            fontWeight: FontWeight.w400,
                            color: AppColors.blackColor
                        )
                    )
                  ]
              )
            ]
          )
        ),
          floatingActionButton: BlocConsumer<OutletBloc,OutletState>(
              bloc: outletBloc,
              listenWhen: (OutletState previous, OutletState current) => current is OutletActionState,
              buildWhen: (OutletState previous, OutletState current) => current is !OutletActionState,
              listener: (BuildContext context , OutletState state){

                if(state is SuccessNavigationState){

                  Navigator.pushNamed(context, RoutesName.outletActivity);

                }

                if(state is FailureToastState){

                  Utils.flushBarMessage(
                      title: AppLocalizations.of(context)!.error,
                      message: AppLocalizations.of(context)!.outletNotDeleted,
                      context: context,
                      bgColor: AppColors.errorBgColor
                  );

                }

              },
              builder: (BuildContext context, OutletState state){

                return LoadingButton(
                  loading: state is DeleteOutletLoadingState ? true : false,
                    bgColor: AppColors.deleteColor,
                    title: AppLocalizations.of(context)!.deleteStore,
                    btnWidth: MediaQuery.sizeOf(context).width / 1.2,
                    btnHeight: MediaQuery.sizeOf(context).height * 0.07,
                    onPressed: ()=> outletBloc.add(
                      DeleteOutletEvent(
                          id: data.id.toString()
                      )
                    )
                );

              }
          ),
          floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat
      )
    );

  }

}