import 'package:ae_indent/l10n/app_localization.dart';
import 'package:ae_indent/src/features/sales/bloc/sales_bloc.dart';
import 'package:ae_indent/src/features/sales/bloc/sales_event.dart';
import 'package:ae_indent/src/features/sales/bloc/sales_state.dart';
import 'package:ae_indent/src/res/colors/app_colors.dart';
import 'package:ae_indent/src/res/components/appbar_widgets.dart';
import 'package:ae_indent/src/utils/routes/routes_name.dart';
import 'package:ae_indent/src/utils/utils.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:google_fonts/google_fonts.dart';

class CounterOutstandingBalance extends StatefulWidget {

  final String empId;

  const CounterOutstandingBalance({super.key, required this.empId});

  @override
  State<CounterOutstandingBalance> createState() => _CounterOutstandingBalanceState();
}

class _CounterOutstandingBalanceState extends State<CounterOutstandingBalance> {

  final AppbarWidgets _appbarWidgets = AppbarWidgets();
  final SalesBloc _salesBloc = SalesBloc();
  final TextEditingController _search = TextEditingController();
  final FocusNode _searchFocus = FocusNode();

  @override
  void initState() {

    super.initState();

    _salesBloc.add(StocksSalesProductEvent(
        empId: widget.empId
    ));

    _search.addListener(() {

      if(_search.text != ''){

        _salesBloc.add(SearchStocksSalesProductEvent(
            empId: widget.empId,
            keyword: _search.text
        ));

      }else{

        _salesBloc.add(StocksSalesProductEvent(
            empId: widget.empId
        ));

      }

    });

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
            backgroundColor: AppColors.whiteColor,
            appBar: AppBar(
                leading: _appbarWidgets.leadingBackButton(
                  onPressed: ()=> Navigator.pushNamed(context, RoutesName.adminHomeActivity),
                ),
                title: _appbarWidgets.appbarTitle(
                    title: AppLocalizations.of(context)!.outStandingBalance
                ),
                centerTitle: true,
                forceMaterialTransparency: true
            ),
            body: Padding(
                padding: EdgeInsets.symmetric(
                    vertical: MediaQuery.sizeOf(context).height * 0.01,
                    horizontal: MediaQuery.sizeOf(context).width * 0.05
                ),
                child: Column(
                    children: <Widget>[
                      BlocConsumer<SalesBloc,SalesState>(
                          bloc: _salesBloc,
                          listener: (BuildContext context, SalesState state){},
                          builder: (BuildContext context, SalesState state){

                            switch(state.runtimeType){

                              case StocksSalesProductLoadingState:
                                return const Center(
                                    child: CircularProgressIndicator(
                                        color: AppColors.primaryColor
                                    )
                                );

                              case StocksSalesProductSuccessState:
                                return Container(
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
                                          Text(
                                              AppLocalizations.of(context)!.overallOutstanding,
                                              style: GoogleFonts.inter(
                                                  fontSize: 14.sp,
                                                  fontWeight: FontWeight.w500,
                                                  color: AppColors.blackColor
                                              )
                                          ),
                                          SizedBox(
                                              height: MediaQuery.sizeOf(context).height * 0.007
                                          ),
                                          Text(
                                              Utils.formatAmount(double.parse(_salesBloc.totalBalance.toString())),
                                              style: GoogleFonts.inter(
                                                  fontSize: 36.sp,
                                                  fontWeight: FontWeight.w700,
                                                  color: AppColors.primaryColor
                                              )
                                          ),
                                          SizedBox(
                                              height: MediaQuery.sizeOf(context).height * 0.007
                                          )
                                        ]
                                    )
                                );

                              case StocksSalesProductErrorState:
                                return  Center(
                                    child: Text(
                                        AppLocalizations.of(context)!.somethingWentWrong
                                    )
                                );

                              default:
                                return Container();

                            }

                          }
                      ),
                      SizedBox(
                          height: MediaQuery.sizeOf(context).height * 0.066,
                          child: TextFormField(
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
                                  hintText: AppLocalizations.of(context)!.search,
                                  hintStyle: GoogleFonts.inter(
                                      color: AppColors.outlineBorderColor,
                                      fontWeight: FontWeight.w400,
                                      fontSize: 12.sp
                                  ),
                                  border: outlinedBorder,
                                  enabledBorder: outlinedBorder,
                                  focusedBorder: outlinedBorder
                              )
                          )
                      ),
                      BlocConsumer<SalesBloc,SalesState>(
                          bloc: _salesBloc,
                          listener: (BuildContext context, SalesState state){},
                          builder: (BuildContext context, SalesState state){

                            switch(state.runtimeType){

                              case StocksSalesProductLoadingState:
                                return const Center(
                                    child: CircularProgressIndicator(
                                        color: AppColors.primaryColor
                                    )
                                );

                              case StocksSalesProductSuccessState:
                                final StocksSalesProductSuccessState successState = state as StocksSalesProductSuccessState;
                                return Expanded(
                                    child: ListView.builder(
                                        shrinkWrap: true,
                                        padding: EdgeInsets.symmetric(
                                            vertical: MediaQuery.sizeOf(context).height * 0.022
                                        ),
                                        itemCount: successState.items.data!.length,
                                        itemBuilder: (BuildContext context, int index){

                                          return double.parse(successState.items.data![index].balance.toString()) < 1 ?
                                          const SizedBox() :
                                          Padding(
                                              padding: EdgeInsets.symmetric(
                                                  vertical: MediaQuery.sizeOf(context).height * 0.01
                                              ),
                                              child: ListTile(
                                                  onTap: ()=> Navigator.pushNamed(context, RoutesName.counterOutstandingBalanceDetailActivity, arguments: <dynamic>[successState.items.data![index], widget.empId]),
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
                                                            Utils.formatAmount(double.parse(successState.items.data![index].balance.toString())),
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
                                );

                              case StocksSalesProductErrorState:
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
            )
        )
    );

  }

}