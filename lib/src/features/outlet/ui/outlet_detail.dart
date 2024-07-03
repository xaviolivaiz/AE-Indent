import 'package:ae_indent/src/features/inventory/ui/inventory_layout.dart';
import 'package:ae_indent/src/features/product/bloc/product_bloc.dart';
import 'package:ae_indent/src/features/product/bloc/product_event.dart';
import 'package:ae_indent/src/features/product/bloc/product_state.dart';
import 'package:ae_indent/src/models/outlet_data_model.dart';
import 'package:ae_indent/src/res/colors/app_colors.dart';
import 'package:ae_indent/src/res/components/chart.dart';
import 'package:ae_indent/src/utils/utils.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:syncfusion_flutter_charts/charts.dart';

class OutletDetail extends StatefulWidget {

  final OutletDataModel data;

  const OutletDetail({super.key, required this.data});

  @override
  State<OutletDetail> createState() => _OutletDetailState();
}

class _OutletDetailState extends State<OutletDetail> {

  final ProductBloc _productBloc = ProductBloc();

  @override
  void initState() {

    super.initState();
    _productBloc.add(SearchedOutletProductEvent(
        storeName: widget.data.name.toString()
    ));

  }

  @override
  Widget build(BuildContext context) {

    final double screenHeight = Utils.getActivityScreenHeight(context);
    final double screenWidth = Utils.getActivityScreenWidth(context);
    ScreenUtil.init(context);

    return InventoryLayout(
      activityName: 'Billing & Outlet',
      child: BlocConsumer<ProductBloc,ProductState>(
        bloc: _productBloc,
        listener: (BuildContext context, ProductState state){},
        builder: (BuildContext context, ProductState state){

          switch(state.runtimeType){

            case SearchedOutletProductLoadingState:
              return const Center(
                child: CircularProgressIndicator()
              );

            case SearchedOutletProductSuccessState:
              final SearchedOutletProductSuccessState successState = state as SearchedOutletProductSuccessState;
              return Column(
                  children: <Widget>[
                    Container(
                      color: AppColors.outletBgColor,
                        margin: EdgeInsets.symmetric(
                            vertical: screenHeight * 0.022
                        ),
                        padding: EdgeInsets.symmetric(
                            vertical: screenHeight * 0.015,
                            horizontal: screenWidth * 0.03
                        ),
                        child: Column(
                          children: <Widget>[
                            Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: <Widget>[
                                  Text(
                                      'Store Name : ${widget.data.name}',
                                      style: TextStyle(
                                          color: AppColors.outletDetailColor,
                                          fontSize: 12.sp
                                      )
                                  ),
                                  Text(
                                      'Location : ${widget.data.location}',
                                      style: TextStyle(
                                          color: AppColors.outletDetailColor,
                                          fontSize: 12.sp
                                      )
                                  )
                                ]
                            ),
                            SizedBox(
                              height: screenHeight * 0.005
                            ),
                            Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: <Widget>[
                                  Text(
                                      'Phone Number : ${widget.data.mobile}',
                                      style: TextStyle(
                                          color: AppColors.outletDetailColor,
                                          fontSize: 12.sp
                                      )
                                  ),
                                  Text(
                                      'Date : 12/06/2024',
                                      style: TextStyle(
                                          color: AppColors.outletDetailColor,
                                          fontSize: 12.sp
                                      )
                                  )
                                ]
                            )
                          ]
                        )
                    ),
                    SfCartesianChart(
                        primaryXAxis: const CategoryAxis(),
                        series: <LineSeries<ChartData, String>>[
                          LineSeries<ChartData, String>(
                              dataSource:  <ChartData>[
                                ChartData('150 ml', 35),
                                ChartData('200 ml', 28),
                                ChartData('250 ml', 34),
                                ChartData('500 ml', _productBloc.halfLitre),
                                ChartData('1000 ml', _productBloc.oneLitre)
                              ],
                              xValueMapper: (ChartData sales, _) => sales.x,
                              yValueMapper: (ChartData sales, _) => sales.y,
                              // Enable data label
                              dataLabelSettings: const DataLabelSettings(
                                  isVisible: true
                              )
                          )
                        ]
                    ),
                    SizedBox(
                      height: screenHeight * 0.03
                    ),
                    Container(
                      width: double.infinity,
                      height: screenHeight * 0.3,
                      color: AppColors.outletBgColor,
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: <Widget>[
                          Row(
                              // mainAxisAlignment: MainAxisAlignment.spaceAround,
                              children: <Widget>[
                                SizedBox(
                                    width: screenWidth * 0.16,
                                    child: Text(
                                        'Number of Product',
                                        style: TextStyle(
                                            fontSize: 11.sp,
                                            color: AppColors.greyColor
                                        )
                                    )
                                ),
                                Container(
                                    width: screenWidth * 0.22,
                                    height: screenHeight * 0.05,
                                    decoration: BoxDecoration(
                                        border: Border.all(
                                            color: AppColors.whiteColor,
                                            width: 3
                                        )
                                    ),
                                    alignment: Alignment.center,
                                    child: Text(
                                        _productBloc.productsCount.toString(),
                                        style: TextStyle(
                                            fontSize: 11.sp,
                                            color: AppColors.greyColor
                                        )
                                    )
                                ),
                                SizedBox(
                                    width: screenWidth * 0.16,
                                    child: Text(
                                        'Cash in Hand',
                                        style: TextStyle(
                                            fontSize: 11.sp,
                                            color: AppColors.greyColor
                                        )
                                    )
                                ),
                                Container(
                                    width: screenWidth * 0.22,
                                    height: screenHeight * 0.05,
                                    decoration: BoxDecoration(
                                        border: Border.all(
                                            color: AppColors.whiteColor,
                                            width: 3
                                        )
                                    ),
                                    alignment: Alignment.center,
                                    child: Text(
                                        _productBloc.totalPrice.toStringAsFixed(2),
                                        style: TextStyle(
                                            fontSize: 13.sp,
                                            color: AppColors.greyColor
                                        )
                                    )
                                )
                              ]
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceAround,
                            children: <Widget>[
                              SizedBox(
                                width: screenWidth * 0.36,
                                child: Text(
                                  'No of Product',
                                  style: TextStyle(
                                    fontSize: 13.sp,
                                    color: AppColors.greyColor
                                  )
                                )
                              ),
                              Container(
                                width: screenWidth * 0.22,
                                height: screenHeight * 0.05,
                                decoration: BoxDecoration(
                                  border: Border.all(
                                    color: AppColors.whiteColor,
                                    width: 3
                                  )
                                ),
                                alignment: Alignment.center,
                                child: Text(
                                  _productBloc.productsCount.toString(),
                                    style: TextStyle(
                                        fontSize: 13.sp,
                                        color: AppColors.greyColor
                                    )
                                )
                              )
                            ]
                          ),
                          Row(
                              mainAxisAlignment: MainAxisAlignment.spaceAround,
                              children: <Widget>[
                                SizedBox(
                                    width: screenWidth * 0.36,
                                  child: Text(
                                      'Total Price',
                                      style: TextStyle(
                                          fontSize: 13.sp,
                                          color: AppColors.greyColor
                                      )
                                  )
                                ),
                                Container(
                                    width: screenWidth * 0.22,
                                    height: screenHeight * 0.05,
                                    decoration: BoxDecoration(
                                        border: Border.all(
                                            color: AppColors.whiteColor,
                                            width: 3
                                        )
                                    ),
                                    alignment: Alignment.center,
                                    child: Text(
                                        _productBloc.totalPrice.toStringAsFixed(2),
                                        style: TextStyle(
                                            fontSize: 13.sp,
                                            color: AppColors.greyColor
                                        )
                                    )
                                )
                              ]
                          ),
                          Row(
                              mainAxisAlignment: MainAxisAlignment.spaceAround,
                              children: <Widget>[
                                SizedBox(
                                  width: screenWidth * 0.36,
                                  child: Text(
                                      'Outstanding balance',
                                      style: TextStyle(
                                          fontSize: 13.sp,
                                          color: AppColors.greyColor
                                      )
                                  )
                                ),
                                Container(
                                    width: screenWidth * 0.22,
                                    height: screenHeight * 0.05,
                                    decoration: BoxDecoration(
                                        border: Border.all(
                                            color: AppColors.whiteColor,
                                            width: 3
                                        )
                                    ),
                                    alignment: Alignment.center,
                                    child: Text(
                                        '',
                                        style: TextStyle(
                                            fontSize: 13.sp,
                                            color: AppColors.greyColor
                                        )
                                    )
                                )
                              ]
                          )
                        ]
                      )
                    )
                  ]
              );

            case SearchedOutletProductErrorState:
              return const Text(
                'something went wrong'
              );

            default:
              return Container();

          }

        }
      )
    );

  }

}