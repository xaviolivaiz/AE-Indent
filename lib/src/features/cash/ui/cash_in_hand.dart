import 'dart:async';

import 'package:ae_indent/src/features/cash/bloc/cash_bloc.dart';
import 'package:ae_indent/src/features/cash/bloc/cash_event.dart';
import 'package:ae_indent/src/features/cash/bloc/cash_state.dart';
import 'package:ae_indent/src/features/inventory/ui/inventory_layout.dart';
import 'package:ae_indent/src/res/colors/app_colors.dart';
import 'package:ae_indent/src/utils/utils.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

class CashInHand extends StatefulWidget {
  const CashInHand({super.key});

  @override
  State<CashInHand> createState() => _CashInHandState();
}

class _CashInHandState extends State<CashInHand> {

  final CashBloc _cashBloc = CashBloc();
  final TextEditingController _searchController = TextEditingController();
  final FocusNode _searchFocus = FocusNode();
  final ScrollController _scrollController = ScrollController();
  final List<Color> _containerColors = <Color>[AppColors.outletComboOne, AppColors.outletComboTwo, AppColors.whiteColor];


  void _filterOutlets() {

    if (_searchController.text.isNotEmpty) {

      _cashBloc.add(SearchOutletCashEvent(
          text: _searchController.text.toString()
      ));

    }

  }

  @override
  void initState() {

    super.initState();
    _cashBloc.add(CashInitialFetchEvent());

    _searchController.addListener(() {

      _filterOutlets();

    });

  }

  @override
  Widget build(BuildContext context) {

    final double screenHeight = Utils.getActivityScreenHeight(context);
    final double screenWidth = Utils.getActivityScreenWidth(context);
    ScreenUtil.init(context);

    return InventoryLayout(
        child: Container(
            width: double.infinity,
            decoration: const BoxDecoration(
                image: DecorationImage(
                    filterQuality: FilterQuality.high,
                    image: AssetImage(
                        'assets/images/app_logo_bg.png'
                    )
                )
            ),
            child: BlocConsumer<CashBloc,CashState>(
                bloc: _cashBloc,
                listener: (BuildContext context, CashState state){},
                builder: (BuildContext context, CashState state){

                  switch(state.runtimeType){

                    case CashLoadingState:
                      return const Center(
                          child: CircularProgressIndicator()
                      );

                    case CashSuccessState:
                      final CashSuccessState successState = state as CashSuccessState;
                      return Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: <Widget>[
                            SizedBox(
                                height: screenHeight * 0.03
                            ),
                            Padding(
                                padding: EdgeInsets.symmetric(
                                    horizontal: screenWidth * 0.033,
                                    vertical: screenHeight * 0.01
                                ),
                                child: const Text(
                                    'Cash in Hand',
                                    style: TextStyle(
                                        color: AppColors.blackColor
                                    )
                                )
                            ),
                            SizedBox(
                                height: screenHeight * 0.01
                            ),
                            Container(
                                width: screenWidth,
                                height: screenHeight * 0.088,
                                color: AppColors.outletBgColor,
                                padding: EdgeInsets.symmetric(
                                    horizontal: screenWidth * 0.033,
                                    vertical: screenHeight * 0.013
                                ),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: <Widget>[
                                    SizedBox(
                                      width: screenWidth / 1.25,
                                      child: TextFormField(
                                          controller: _searchController,
                                          keyboardType: TextInputType.text,
                                          textAlignVertical: TextAlignVertical.center,
                                          focusNode: _searchFocus,
                                          decoration: InputDecoration(
                                              prefixIcon: Image.asset(
                                                  'assets/images/search.png'
                                              ),
                                              filled: true,
                                              hintText: 'Search...',
                                              hintStyle: const TextStyle(
                                                  color: AppColors.outletBgColor
                                              ),
                                              fillColor: AppColors.whiteColor,
                                              border: OutlineInputBorder(
                                                  borderSide: const BorderSide(
                                                      color: AppColors.whiteColor
                                                  ),
                                                borderRadius: BorderRadius.circular(18)
                                              ),
                                              enabledBorder: OutlineInputBorder(
                                                  borderSide: const BorderSide(
                                                      color: AppColors.whiteColor
                                                  ),
                                                  borderRadius: BorderRadius.circular(18)
                                              )
                                          ),
                                          onTap: () {

                                            Timer(const Duration(milliseconds: 200), () {

                                              _scrollController.jumpTo(_scrollController.position.maxScrollExtent);

                                            });

                                          }
                                      )
                                    ),
                                    SvgPicture.asset(
                                      'assets/images/filter.svg'
                                    )
                                  ]
                                )
                            ),
                            SizedBox(
                                height: screenHeight * 0.03
                            ),
                            Container(
                                color: AppColors.blueTextColor,
                                // height: screenHeight * 0.066,
                                padding: EdgeInsets.symmetric(
                                    horizontal: screenWidth * 0.045
                                ),
                                child: SingleChildScrollView(
                                    scrollDirection: Axis.horizontal,
                                    child: DataTable(
                                        showBottomBorder: true,
                                        columnSpacing: 66,
                                        // headingTextStyle: const TextStyle(
                                        //     color: AppColors.appPrimaryColor
                                        // ),
                                        columns: const <DataColumn>[
                                          DataColumn(
                                              label: Text(
                                                  'Store Name'
                                              )
                                          ),
                                          DataColumn(
                                              label: Text(
                                                  'Location'
                                              )
                                          ),
                                          DataColumn(
                                              label: Text(
                                                  'No of Items'
                                              )
                                          ),
                                          DataColumn(
                                              label: Text(
                                                  'Total Price'
                                              )
                                          ),
                                          DataColumn(
                                              label: Text(
                                                  'Date'
                                              )
                                          ),
                                          DataColumn(
                                              label: Text(
                                                  'Outstanding Balance'
                                              )
                                          ),
                                          DataColumn(
                                              label: Text(
                                                  ''
                                              )
                                          )
                                        ],
                                        rows: List<DataRow>.generate(successState.items.length, (int index){

                                          return DataRow(
                                              cells: <DataCell>[
                                                DataCell(
                                                    Text(
                                                        successState.items[index].outletName.toString()
                                                    )
                                                ),
                                                DataCell(
                                                    Text(
                                                        successState.items[index].location.toString()
                                                    )
                                                ),
                                                DataCell(
                                                    Text(
                                                        successState.items[index].itemsCount.toString()
                                                    )
                                                ),
                                                DataCell(
                                                    Text(
                                                        successState.items[index].totalPrice.toString()
                                                    )
                                                ),
                                                DataCell(
                                                    Text(
                                                        successState.items[index].date.toString()
                                                    )
                                                ),
                                                DataCell(
                                                    Text(
                                                        successState.items[index].outstandingBalance.toString()
                                                    )
                                                ),
                                                DataCell(
                                                    Text(
                                                        successState.items[index].outstandingBalance.toString()
                                                    )
                                                )
                                              ]
                                          );

                                        })
                                    )
                                )
                                // Row(
                                //     mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                //     children: <Widget>[
                                //       Text(
                                //           'Store Name',
                                //           style: TextStyle(
                                //               color: AppColors.greyColor,
                                //               fontSize: 14.sp
                                //           )
                                //       ),
                                //       Text(
                                //           'Location',
                                //           style: TextStyle(
                                //               color: AppColors.greyColor,
                                //               fontSize: 14.sp
                                //           )
                                //       )
                                //     ]
                                // )
                            ),
                            // ListView.builder(
                            //     shrinkWrap: true,
                            //     padding: EdgeInsets.zero,
                            //     physics: const NeverScrollableScrollPhysics(),
                            //     itemCount: successState.items.length,
                            //     itemBuilder: (BuildContext context, int index){
                            //
                            //       return Container(
                            //         decoration: BoxDecoration(
                            //             color: _containerColors[index % _containerColors.length]
                            //         ),
                            //         child: Column(
                            //             children: <Widget>[
                            //               Padding(
                            //                 padding: EdgeInsets.symmetric(
                            //                     horizontal: screenWidth * 0.045
                            //                 ),
                            //                 child: InkWell(
                            //                     onTap: ()=> Navigator.pushNamed(context, RoutesName.outletDetailActivity, arguments: successState.items[index]),
                            //                     child: Row(
                            //                         mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            //                         children: <Widget>[
                            //                           Text(
                            //                               successState.items[index].outletName.toString(),
                            //                               style: TextStyle(
                            //                                   color: AppColors.blackColor,
                            //                                   fontSize: 14.sp
                            //                               )
                            //                           ),
                            //                           Text(
                            //                               successState.items[index].location.toString(),
                            //                               style: TextStyle(
                            //                                   color: AppColors.blackColor,
                            //                                   fontSize: 14.sp
                            //                               )
                            //                           )
                            //                         ]
                            //                     )
                            //                 ),
                            //               ),
                            //               const Divider(
                            //                   color: AppColors.blackColor
                            //               )
                            //             ]
                            //         ),
                            //       );
                            //
                            //     }
                            // )
                          ]
                      );

                    case CashErrorState:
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