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

class Sales extends StatefulWidget {
  const Sales({super.key});

  @override
  State<Sales> createState() => _SalesState();
}

class _SalesState extends State<Sales> {

  final AppbarWidgets _appbarWidgets = AppbarWidgets();
  final FocusNode _searchFocus = FocusNode();
  final TextEditingController _search = TextEditingController();
  final OutletBloc _outletBloc = OutletBloc();

  @override
  void initState() {

    super.initState();
    _outletBloc.add(OutletInitialFetchEvent());

  }

  @override
  void dispose() {

    super.dispose();
    _search.dispose();
    _searchFocus.dispose();

  }

  @override
  Widget build(BuildContext context) {

    final double screenHeight = Utils.getActivityScreenHeight(context);
    final double screenWidth = Utils.getActivityScreenWidth(context);
    ScreenUtil.init(context);
    const OutlineInputBorder outlinedBorder =  OutlineInputBorder(
        borderRadius: BorderRadius.all(
            Radius.circular(8)
        ),
        borderSide: BorderSide(
            color: AppColors.outlineBorderColor,
            width: 1.3
        )
    );

    return Scaffold(
        appBar: AppBar(
            leading: _appbarWidgets.leadingBackButton(
                onPressed: ()=> Navigator.pushNamed(context, RoutesName.salesShiftActivity)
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
                            Container(
                                margin: EdgeInsets.only(
                                    bottom: screenHeight * 0.022
                                ),
                                height: screenHeight * 0.055,
                                child: TextFormField(
                                    focusNode: _searchFocus,
                                    keyboardType: TextInputType.text,
                                    controller: _search,
                                    textInputAction: TextInputAction.done,
                                    decoration: InputDecoration(
                                        prefixIcon: Padding(
                                            padding: EdgeInsets.symmetric(
                                                vertical: screenHeight * 0.013
                                            ),
                                            child: SvgPicture.asset(
                                                'assets/images/ic_search.svg'
                                            )
                                        ),
                                        hintText: 'Search by Keyword',
                                        hintStyle: GoogleFonts.inter(
                                            color: AppColors.searchHintTextColor,
                                            fontWeight: FontWeight.w400,
                                            fontSize: 12.sp
                                        ),
                                        border: outlinedBorder,
                                        enabledBorder: outlinedBorder,
                                        focusedBorder: outlinedBorder
                                    ),
                                    onFieldSubmitted: (String val){}
                                )
                            ),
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
                                          onTap: ()=> Navigator.pushNamed(context, RoutesName.salesDetailActivity),
                                          tileColor: AppColors.outletBgColor,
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
    );

  }

}