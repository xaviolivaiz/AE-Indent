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
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:google_fonts/google_fonts.dart';

class EmployeeOutstandingBalance extends StatefulWidget {

  final String empId;

  const EmployeeOutstandingBalance({super.key, required this.empId});

  @override
  State<EmployeeOutstandingBalance> createState() => _EmployeeOutstandingBalanceState();
}

class _EmployeeOutstandingBalanceState extends State<EmployeeOutstandingBalance> {

  final AppbarWidgets _appbarWidgets = AppbarWidgets();
  final SalesBloc _salesBloc = SalesBloc();
  final TextEditingController _search = TextEditingController();
  final FocusNode _searchFocus = FocusNode();

  @override
  void initState() {

    super.initState();

    _salesBloc.add(SalesProductEvent(
        empId: widget.empId
    ));

    _search.addListener(() {

      if(_search.text != ''){

        _salesBloc.add(SearchSalesProductEvent(
            empId: widget.empId,
            keyword: _search.text
        ));

      }else{

        _salesBloc.add(SalesProductEvent(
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
        onPopInvoked: (bool val)=> Navigator.pushNamed(context, RoutesName.employeeHomeActivity),
        child: Scaffold(
            backgroundColor: AppColors.whiteColor,
            appBar: AppBar(
                leading: _appbarWidgets.leadingBackButton(
                  onPressed: ()=> Navigator.pushNamed(context, RoutesName.employeeHomeActivity),
                ),
                title: _appbarWidgets.appbarTitle(
                    title: 'Outstanding Balance'
                ),
                actions: <Widget>[
                  InkWell(
                      onTap: ()=> Navigator.pushNamed(context, RoutesName.employeeFilterOutstandingBalanceActivity, arguments: widget.empId),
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
                    children: <Widget>[
                      SizedBox(
                          height: MediaQuery.sizeOf(context).height * 0.03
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
                                  hintText: 'Search',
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

                              case SalesProductLoadingState:
                                return const Center(
                                    child: CircularProgressIndicator()
                                );

                              case SalesProductSuccessState:

                                final SalesProductSuccessState successState = state as SalesProductSuccessState;

                                return Expanded(
                                    child: ListView.builder(
                                        shrinkWrap: true,
                                        padding: EdgeInsets.symmetric(
                                            vertical: MediaQuery.sizeOf(context).height * 0.022
                                        ),
                                        itemCount: successState.items.data!.length,
                                        itemBuilder: (BuildContext context, int index){

                                          return Padding(
                                              padding: EdgeInsets.symmetric(
                                                  vertical: MediaQuery.sizeOf(context).height * 0.01
                                              ),
                                              child: ListTile(
                                                  onTap: ()=> Navigator.pushNamed(context, RoutesName.outstandingBalanceDetailActivity, arguments: <dynamic>[successState.items.data![index], widget.empId]),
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

                              case SalesProductErrorState:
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
                    ]
                )
            )
        )
    );

  }

}