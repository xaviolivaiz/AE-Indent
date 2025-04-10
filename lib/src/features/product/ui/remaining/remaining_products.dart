import 'dart:developer';

import 'package:ae_indent/src/features/product/bloc/remaining_products_bloc.dart';
import 'package:ae_indent/src/features/product/bloc/remaining_products_event.dart';
import 'package:ae_indent/src/features/product/bloc/remaining_products_state.dart';
import 'package:ae_indent/src/models/api_models/remaining_products_data_model.dart';
import 'package:ae_indent/src/res/colors/app_colors.dart';
import 'package:ae_indent/src/res/components/appbar_widgets.dart';
import 'package:ae_indent/src/res/data_urls/api_urls.dart';
import 'package:ae_indent/src/utils/date_format.dart';
import 'package:ae_indent/src/utils/routes/routes_name.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

class RemainingProducts extends StatefulWidget {

  final String date;
  final String shift;
  final String empId;

  const RemainingProducts({super.key, required this.date, required this.shift, required this.empId});

  @override
  State<RemainingProducts> createState() => _RemainingProductsState();
}

class _RemainingProductsState extends State<RemainingProducts> {

  final AppbarWidgets _appbarWidgets = AppbarWidgets();
  final RemainingProductsBloc _remainingProductsBloc = RemainingProductsBloc();

  @override
  void initState() {

    super.initState();

    _remainingProductsBloc.add(RemainingProductsInitialFetchEvent(
      date: DateFormat.changeDateFormat(widget.date),
      shift: widget.shift,
      empId: widget.empId
    ));

  }

  @override
  Widget build(BuildContext context) {

    return PopScope(
        canPop: false,
      onPopInvoked: (bool val)=> Navigator.pushNamed(context, RoutesName.adminHomeActivity),
      child: BlocConsumer<RemainingProductsBloc,RemainingProductsState>(
          bloc: _remainingProductsBloc,
          listener: (BuildContext context, RemainingProductsState state){},
          builder: (BuildContext context, RemainingProductsState state){

            switch(state.runtimeType){

              case RemainingProductsLoadingState:
                return const Scaffold(
                  backgroundColor: AppColors.whiteColor,
                  body: Center(
                      child: CircularProgressIndicator(
                        color: AppColors.primaryColor
                      )
                  )
                );

              case RemainingProductsSuccessState:
                final RemainingProductsSuccessState successState = state as RemainingProductsSuccessState;
                return Scaffold(
                    backgroundColor: AppColors.whiteColor,
                    appBar: AppBar(
                        leading: _appbarWidgets.leadingBackButton(
                            onPressed: ()=> Navigator.pushNamed(context, RoutesName.adminHomeActivity)
                        ),
                        title: _appbarWidgets.appbarTitle(
                            title: 'Remaining Product'
                        ),
                        centerTitle: true,
                        forceMaterialTransparency: true
                    ),
                    body: ListView.builder(
                        itemCount: successState.items.data!.length,
                        padding: EdgeInsets.symmetric(
                            vertical: MediaQuery.sizeOf(context).height * 0.013,
                            horizontal: MediaQuery.sizeOf(context).width * 0.05
                        ),
                        itemBuilder: (BuildContext context, int index){

                          final Data listValue = successState.items.data![index];

                          return Padding(
                            padding: EdgeInsets.symmetric(
                                vertical: MediaQuery.sizeOf(context).height * 0.018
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
                                        color: AppColors.productImageBgColor,
                                      image: DecorationImage(
                                          image: CachedNetworkImageProvider(
                                              '${ApiUrls.imageUrl}${listValue.imageUrl}'
                                          )
                                      )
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
                                    listValue.productDetails.toString(),
                                    style: GoogleFonts.inter(
                                        fontSize: 14.sp,
                                        fontWeight: FontWeight.w700,
                                        color: AppColors.primaryColor
                                    )
                                ),
                                trailing: Container(
                                    alignment: Alignment.center,
                                    decoration: BoxDecoration(
                                        color: AppColors.primaryColor,
                                        borderRadius: BorderRadius.circular(8)
                                    ),
                                    width: MediaQuery.sizeOf(context).width * 0.25,
                                    height: MediaQuery.sizeOf(context).height * 0.04,
                                    child: Text(
                                        'Remaining ${listValue.quantity}',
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
                );

              case RemainingProductsErrorState:
                return const Scaffold(
                    backgroundColor: AppColors.whiteColor,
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