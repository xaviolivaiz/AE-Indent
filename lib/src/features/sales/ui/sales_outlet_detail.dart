import 'package:ae_indent/src/features/sales/bloc/sales_bloc.dart';
import 'package:ae_indent/src/features/sales/bloc/sales_event.dart';
import 'package:ae_indent/src/features/sales/bloc/sales_state.dart';
import 'package:ae_indent/src/models/api_models/outlets_data_model.dart' as outlet_data;
import 'package:ae_indent/src/models/api_models/sales_outlet_product_detail_model.dart';
import 'package:ae_indent/src/res/colors/app_colors.dart';
import 'package:ae_indent/src/res/components/appbar_widgets.dart';
import 'package:ae_indent/src/utils/date_format.dart';
import 'package:ae_indent/src/utils/extensions.dart';
import 'package:ae_indent/src/utils/routes/routes_name.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:google_fonts/google_fonts.dart';

class SalesOutletDetail extends StatefulWidget {

  final String date;
  final String shift;
  final outlet_data.Data outlet;
  final String empId;

  const SalesOutletDetail({super.key, required this.date, required this.shift, required this.outlet, required this.empId});

  @override
  State<SalesOutletDetail> createState() => _SalesOutletDetailState();
}

class _SalesOutletDetailState extends State<SalesOutletDetail> {

  final AppbarWidgets _appbarWidgets = AppbarWidgets();
  final SalesBloc _salesBloc = SalesBloc();

  @override
  void initState() {

    super.initState();

    _salesBloc.add(SalesOutletProductDetailEvent(
        outletName: widget.outlet.name.toString(),
      shift: widget.shift.toString(),
      date: DateFormat.changeDateFormat(widget.date.toString()),
      empId: widget.empId
    ));

  }

  @override
  Widget build(BuildContext context) {

    return PopScope(
        canPop: false,
      onPopInvoked: (bool val)=> Navigator.pushNamed(context, RoutesName.adminHomeActivity),
      child: BlocConsumer<SalesBloc,SalesState>(
          bloc: _salesBloc,
          listener: (BuildContext context, SalesState state){},
          builder: (BuildContext context, SalesState state){

            switch(state.runtimeType){

              case SalesOutletProductDetailLoadingState:
                return const Scaffold(
                    backgroundColor: AppColors.whiteColor,
                    body: Center(
                        child: CircularProgressIndicator()
                    )
                );

              case SalesOutletProductDetailSuccessState:
                final SalesOutletProductDetailSuccessState successState = state as SalesOutletProductDetailSuccessState;
                return Scaffold(
                    backgroundColor: AppColors.whiteColor,
                    appBar: AppBar(
                        leading: _appbarWidgets.leadingBackButton(
                            onPressed: ()=> Navigator.pushNamed(context, RoutesName.adminHomeActivity)
                        ),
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
                                      height: MediaQuery.sizeOf(context).height * 0.03
                                  ),
                                  ListTile(
                                      tileColor: AppColors.whiteColor,
                                      title: Row(
                                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                          children: <Widget>[
                                            Text(
                                                widget.outlet.name.toString(),
                                                style: GoogleFonts.inter(
                                                    fontSize: 12.sp,
                                                    fontWeight: FontWeight.w400,
                                                    color: AppColors.blackColor
                                                )
                                            ),
                                            Text(
                                                widget.outlet.id.toString(),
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
                                                widget.outlet.location.toString(),
                                                style: GoogleFonts.inter(
                                                    fontSize: 11.sp,
                                                    fontWeight: FontWeight.w400,
                                                    color: AppColors.primaryColor
                                                )
                                            )
                                          ]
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
                                  Text(
                                      'Add Products',
                                      style: GoogleFonts.inter(
                                          fontSize: 12.sp,
                                          fontWeight: FontWeight.w500,
                                          color: AppColors.blackColor
                                      )
                                  ),
                                  ListView.builder(
                                      padding: EdgeInsets.symmetric(
                                          vertical: MediaQuery.sizeOf(context).height * 0.022
                                      ),
                                      shrinkWrap: true,
                                      physics: const NeverScrollableScrollPhysics(),
                                      itemCount: successState.items.data!.length,
                                      itemBuilder: (BuildContext context, int index){

                                        final Data listValue = successState.items.data![index];

                                        return Padding(
                                            padding: EdgeInsets.symmetric(
                                                vertical: MediaQuery.sizeOf(context).height * 0.013
                                            ),
                                            child: ListTile(
                                                tileColor: AppColors.productTileColor,
                                                leading: Container(
                                                    width: MediaQuery.sizeOf(context).width * 0.13,
                                                    height: double.infinity,
                                                    padding: EdgeInsets.symmetric(
                                                        vertical: MediaQuery.sizeOf(context).height * 0.01
                                                    ),
                                                    decoration: BoxDecoration(
                                                        borderRadius: BorderRadius.circular(18),
                                                        color: AppColors.productImageBgColor
                                                    ),
                                                    child: Image.asset(
                                                        'assets/images/milk-1.png'
                                                    )
                                                ),
                                                title: Text(
                                                    listValue.productName.toString(),
                                                    style: GoogleFonts.inter(
                                                        fontSize: 12.sp,
                                                        fontWeight: FontWeight.w400,
                                                        color: AppColors.blackColor
                                                    )
                                                ),
                                                subtitle: Text(
                                                    int.parse(listValue.productPrice.toString()).inRupeesFormat(),
                                                    style: GoogleFonts.inter(
                                                        fontSize: 14.sp,
                                                        fontWeight: FontWeight.w700,
                                                        color: AppColors.primaryColor
                                                    )
                                                ),
                                                trailing: Container(
                                                    alignment: Alignment.center,
                                                    decoration: BoxDecoration(
                                                        color: AppColors.greenColor,
                                                        borderRadius: BorderRadius.circular(8)
                                                    ),
                                                    width: MediaQuery.sizeOf(context).width * 0.13,
                                                    height: MediaQuery.sizeOf(context).height * 0.045,
                                                    child: Text(
                                                        'Qty ${listValue.quantity}',
                                                        style: GoogleFonts.inter(
                                                            fontSize: 11.sp,
                                                            fontWeight: FontWeight.w500,
                                                            color: AppColors.whiteColor
                                                        )
                                                    )
                                                )
                                            )
                                        );

                                      }
                                  )
                                ]
                            )
                        )
                    ),
                    bottomNavigationBar: BottomAppBar(
                        height: MediaQuery.sizeOf(context).height * 0.13,
                        padding: EdgeInsets.symmetric(
                            vertical: MediaQuery.sizeOf(context).height * 0.033,
                            horizontal: MediaQuery.sizeOf(context).width * 0.045
                        ),
                        color: AppColors.whiteColor,
                        shadowColor: AppColors.whiteColor,
                        elevation: 0,
                        child: Container(
                            decoration: BoxDecoration(
                                color: AppColors.primaryColor,
                                borderRadius: BorderRadius.circular(11)
                            ),
                            height: double.infinity,
                            width: double.infinity,
                            padding: EdgeInsets.symmetric(
                                horizontal: MediaQuery.sizeOf(context).width * 0.022
                            ),
                            child: Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: <Widget>[
                                  Text(
                                      'Total',
                                      style: GoogleFonts.inter(
                                          fontSize: 16.sp,
                                          fontWeight: FontWeight.w500,
                                          color: AppColors.whiteColor
                                      )
                                  ),
                                  Text(
                                      _salesBloc.totalDetailValue.inRupeesFormat(),
                                      style: GoogleFonts.inter(
                                          fontSize: 16.sp,
                                          fontWeight: FontWeight.w600,
                                          color: AppColors.whiteColor
                                      )
                                  )
                                ]
                            )
                        )
                    )
                );

              case SalesOutletProductDetailErrorState:
                return const Scaffold(
                    body: Center(
                        child: Text(
                            'something went wrong'
                        )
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