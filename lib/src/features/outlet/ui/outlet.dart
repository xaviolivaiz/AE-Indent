import 'package:ae_indent/l10n/app_localization.dart';
import 'package:ae_indent/src/features/outlet/bloc/outlet_bloc.dart';
import 'package:ae_indent/src/features/outlet/bloc/outlet_event.dart';
import 'package:ae_indent/src/features/outlet/bloc/outlet_state.dart';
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

  const Outlet({super.key});

  @override
  State<Outlet> createState() => _OutletState();
}

class _OutletState extends State<Outlet> {

  final AppbarWidgets _appbarWidgets = AppbarWidgets();
  final OutletBloc _outletBloc = OutletBloc();
  final TextEditingController _search = TextEditingController();
  final FocusNode _searchFocus = FocusNode();

  @override
  void initState() {

    super.initState();

    _outletBloc.add(OutletInitialFetchEvent(
      isAdmin: true
    ));

    _search.addListener(() {

      if(_search.text != ''){

        _outletBloc.add(SearchOutletEvent(
            keyword: _search.text,
            isAdmin: true
        ));

      }else{

        _outletBloc.add(OutletInitialFetchEvent(
            isAdmin: true
        ));

      }

    });

  }

  @override
  void dispose() {

    super.dispose();
    _search.dispose();
    _searchFocus.dispose();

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
      onPopInvokedWithResult: (bool val, Object? res)=> Navigator.pushNamed(context, RoutesName.adminHomeActivity),
      child: Scaffold(
        appBar: AppBar(
            leading: _appbarWidgets.leadingBackButton(
                onPressed: ()=> Navigator.pushNamed(context, RoutesName.adminHomeActivity)
            ),
            title: _appbarWidgets.appbarTitle(
                title: AppLocalizations.of(context)!.outlets
            ),
            centerTitle: true,
            forceMaterialTransparency: true
        ),
        body: Padding(
          padding: EdgeInsets.symmetric(
              horizontal: MediaQuery.sizeOf(context).width * 0.05,
              vertical: MediaQuery.sizeOf(context).height * 0.013
          ),
          child: Column(
            children: <Widget>[
              TextFormField(
                  focusNode: _searchFocus,
                  keyboardType: TextInputType.text,
                  controller: _search,
                  textInputAction: TextInputAction.done,
                  decoration: InputDecoration(
                      prefixIcon: Padding(
                          padding: EdgeInsets.symmetric(
                              vertical: MediaQuery.sizeOf(context).height * 0.013
                          ),
                          child: SvgPicture.asset(
                              'assets/images/ic_search.svg'
                          )
                      ),
                      hintText: AppLocalizations.of(context)!.searchOutletName,
                      hintStyle: GoogleFonts.inter(
                          color: AppColors.outlineBorderColor,
                          fontWeight: FontWeight.w400,
                          fontSize: 12.sp
                      ),
                      border: outlinedBorder,
                      enabledBorder: outlinedBorder,
                      focusedBorder: outlinedBorder
                  )
              ),
              BlocConsumer<OutletBloc,OutletState>(
                  bloc: _outletBloc,
                  listenWhen: (OutletState previous, OutletState current) => current is OutletActionState,
                  buildWhen: (OutletState previous, OutletState current) => current is !OutletActionState,
                  listener: (BuildContext context, OutletState state){

                    if(state is SuccessNavigationState){

                      Navigator.pushNamed(context, RoutesName.outletActivity);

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
                        return Expanded(
                          child: ListView.builder(
                              padding: EdgeInsets.symmetric(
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
                          )
                        );

                      case OutletErrorState:
                        return Center(
                            child: Text(
                                AppLocalizations.of(context)!.somethingWentWrong
                            )
                        );

                      default:
                        return Container();

                    }

                  }
              )
            ]
          )
        ),
          floatingActionButton: FloatingActionButton(
              elevation: 0,
              backgroundColor: Colors.transparent,
              shape: const CircleBorder(),
              onPressed: ()=> Navigator.pushNamed(context, RoutesName.addOutletActivity),
              child: SvgPicture.asset(
                  'assets/images/ic_add.svg'
              )
          )
      )
    );

  }

}