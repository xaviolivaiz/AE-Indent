import 'dart:async';

import 'package:ae_indent/src/features/inventory/ui/inventory_layout.dart';
import 'package:ae_indent/src/features/outlet/bloc/outlet_bloc.dart';
import 'package:ae_indent/src/features/outlet/bloc/outlet_event.dart';
import 'package:ae_indent/src/features/outlet/bloc/outlet_state.dart';
import 'package:ae_indent/src/res/colors/app_colors.dart';
import 'package:ae_indent/src/utils/routes/routes_name.dart';
import 'package:ae_indent/src/utils/utils.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class DiaryOutlets extends StatefulWidget {
  const DiaryOutlets({super.key});

  @override
  State<DiaryOutlets> createState() => _DiaryOutletsState();
}

class _DiaryOutletsState extends State<DiaryOutlets> {

  final OutletBloc _outletBloc = OutletBloc();
  final TextEditingController _searchController = TextEditingController();
  final FocusNode _searchFocus = FocusNode();
  final ScrollController _scrollController = ScrollController();
  final List<Color> _containerColors = <Color>[AppColors.outletComboOne, AppColors.outletComboTwo, AppColors.whiteColor];

  void _filterOutlets() {

    if (_searchController.text.isNotEmpty) {

      _outletBloc.add(SearchOutletEvent(
          text: _searchController.text.toString()
      ));

    }

  }

  @override
  void initState() {

    super.initState();
    _outletBloc.add(OutletInitialFetchEvent());

    _searchController.addListener(() {

      _filterOutlets();

    });

  }

  @override
  void dispose() {

    super.dispose();
    _searchController.dispose();
    _searchFocus.dispose();

  }

  @override
  Widget build(BuildContext context) {

    final double screenHeight = Utils.getActivityScreenHeight(context);
    final double screenWidth = Utils.getActivityScreenWidth(context);
    ScreenUtil.init(context);

    return InventoryLayout(
      isSlideShow: false,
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
            child: BlocConsumer<OutletBloc,OutletState>(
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
                      return Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: <Widget>[
                            SizedBox(
                                height: screenHeight * 0.03
                            ),
                            Container(
                                width: screenWidth,
                                height: screenHeight * 0.088,
                                color: AppColors.outletBgColor,
                                padding: EdgeInsets.symmetric(
                                    horizontal: screenWidth * 0.05,
                                    vertical: screenHeight * 0.013
                                ),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: <Widget>[
                                    Text(
                                        'Store Name',
                                        style: TextStyle(
                                            color: AppColors.greyColor,
                                            fontSize: 14.sp
                                        )
                                    ),
                                    SizedBox(
                                      width: screenWidth / 1.6,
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
                                              border: const OutlineInputBorder(
                                                  borderSide: BorderSide(
                                                      color: AppColors.whiteColor
                                                  )
                                              ),
                                              enabledBorder: const OutlineInputBorder(
                                                  borderSide: BorderSide(
                                                      color: AppColors.whiteColor
                                                  )
                                              )
                                          ),
                                          onTap: () {

                                            Timer(const Duration(milliseconds: 200), () {

                                              _scrollController.jumpTo(_scrollController.position.maxScrollExtent);

                                            });

                                          }
                                      )
                                    )
                                  ]
                                )
                            ),
                            SizedBox(
                                height: screenHeight * 0.016
                            ),
                            ListView.builder(
                                shrinkWrap: true,
                                padding: EdgeInsets.zero,
                                physics: const NeverScrollableScrollPhysics(),
                                itemCount: successState.items.length,
                                itemBuilder: (BuildContext context, int index){

                                  return Container(
                                    decoration: BoxDecoration(
                                        color: _containerColors[index % _containerColors.length]
                                    ),
                                    child: Column(
                                        children: <Widget>[
                                          Padding(
                                            padding: EdgeInsets.symmetric(
                                                horizontal: screenWidth * 0.045
                                            ),
                                            child: InkWell(
                                                onTap: ()=> Navigator.pushNamed(context, RoutesName.diaryProductsActivity, arguments: successState.items[index]),
                                                child: Row(
                                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                    children: <Widget>[
                                                      Text(
                                                          successState.items[index].name.toString(),
                                                          style: TextStyle(
                                                              color: AppColors.blackColor,
                                                              fontSize: 14.sp
                                                          )
                                                      ),
                                                      Text(
                                                          successState.items[index].location.toString(),
                                                          style: TextStyle(
                                                              color: AppColors.blackColor,
                                                              fontSize: 14.sp
                                                          )
                                                      )
                                                    ]
                                                )
                                            )
                                          ),
                                          const Divider(
                                              color: AppColors.blackColor
                                          )
                                        ]
                                    )
                                  );

                                }
                            )
                          ]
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
        )
    );

  }

}