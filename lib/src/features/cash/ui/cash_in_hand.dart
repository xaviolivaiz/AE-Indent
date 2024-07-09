import 'dart:async';

import 'package:ae_indent/src/features/cash/bloc/cash_bloc.dart';
import 'package:ae_indent/src/features/cash/bloc/cash_event.dart';
import 'package:ae_indent/src/features/cash/bloc/cash_state.dart';
import 'package:ae_indent/src/features/cash/ui/cash_in_hand_info.dart';
import 'package:ae_indent/src/features/inventory/ui/inventory_layout.dart';
import 'package:ae_indent/src/res/colors/app_colors.dart';
import 'package:ae_indent/src/utils/date_format.dart';
import 'package:ae_indent/src/utils/routes/routes_name.dart';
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
      activityName: 'Cash in Hand',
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
                            Container(
                              alignment: Alignment.centerRight,
                                padding: EdgeInsets.symmetric(
                                    horizontal: screenWidth * 0.033,
                                    vertical: screenHeight * 0.01
                                ),
                                child: InkWell(
                                  onTap: (){

                                    showModalBottomSheet(
                                      shape: const RoundedRectangleBorder(
                                        borderRadius: BorderRadius.vertical(
                                          top: Radius.circular(18),
                                          bottom: Radius.circular(18)
                                        )
                                      ),
                                        context: context, 
                                        builder: (BuildContext context){
                                          
                                          return CashInHandInfo(
                                              screenHeight: screenHeight, 
                                              cashBloc: _cashBloc, 
                                              screenWidth: screenWidth
                                          );
                                          
                                        }
                                    );

                                  },
                                  child: const Icon(
                                      Icons.info_outline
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
                                    InkWell(
                                      onTap: () async {

                                        await showDateRangePicker(
                                            context: context,
                                            saveText: 'Confirm',
                                            initialEntryMode: DatePickerEntryMode.calendarOnly,
                                            firstDate: DateTime(2022),
                                            lastDate: DateTime(3000)
                                        ).then((DateTimeRange? val){

                                          if(val != null){

                                            _cashBloc.add(FilterOutletCashEvent(
                                                startDate: val.start,
                                              endDate: val.end
                                            ));

                                          }

                                        });

                                      },
                                      child: SvgPicture.asset(
                                        'assets/images/filter.svg'
                                      )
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
                                    horizontal: screenWidth * 0.018
                                ),
                                child: SingleChildScrollView(
                                    scrollDirection: Axis.horizontal,
                                    child: DataTable(
                                        showBottomBorder: true,
                                        columnSpacing: 8,
                                        border: const TableBorder(
                                          horizontalInside: BorderSide(
                                            color: AppColors.whiteColor
                                          )
                                        ),
                                        headingTextStyle: const TextStyle(
                                            color: AppColors.whiteColor
                                        ),
                                        columns: const <DataColumn>[
                                          DataColumn(
                                              label: Text(
                                                  'Store'
                                              )
                                          ),
                                          DataColumn(
                                              label: Text(
                                                  'Location'
                                              )
                                          ),
                                          DataColumn(
                                              label: Text(
                                                  'Items'
                                              )
                                          ),
                                          DataColumn(
                                              label: Text(
                                                  'Price'
                                              )
                                          ),
                                          DataColumn(
                                              label: Text(
                                                  'Date'
                                              )
                                          ),
                                          DataColumn(
                                              label: Text(
                                                  'Balance'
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
                                                        DateFormat.changeDateFormat(DateFormat.getDate(successState.items[index].date.toString()))
                                                    )
                                                ),
                                                DataCell(
                                                    Text(
                                                        successState.items[index].outstandingBalance.toString()
                                                    )
                                                ),
                                                DataCell(
                                                    InkWell(
                                                      onTap: (){

                                                        _cashBloc.add(DeleteOutletCashEvent(successState.items[index].id.toString()));

                                                        Navigator.pushNamed(context, RoutesName.cashInHandActivity);

                                                      },
                                                      child: const Icon(
                                                        Icons.delete_forever_outlined,
                                                        color: AppColors.whiteColor
                                                      )
                                                    )
                                                )
                                              ]
                                          );

                                        })
                                    )
                                )
                            )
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