import 'package:ae_indent/src/features/inventory/ui/inventory_layout.dart';
import 'package:ae_indent/src/features/outlet/bloc/outlet_bloc.dart';
import 'package:ae_indent/src/features/outlet/bloc/outlet_event.dart';
import 'package:ae_indent/src/features/outlet/bloc/outlet_state.dart';
import 'package:ae_indent/src/res/colors/app_colors.dart';
import 'package:ae_indent/src/utils/utils.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class Outlet extends StatefulWidget {
  const Outlet({super.key});

  @override
  State<Outlet> createState() => _OutletState();
}

class _OutletState extends State<Outlet> {

  final OutletBloc _outletBloc = OutletBloc();
  final TextEditingController _searchController = TextEditingController();
  final FocusNode _searchFocus = FocusNode();

  @override
  void initState() {

    super.initState();
    _outletBloc.add(OutletInitialFetchEvent());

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
        child: Container(
          height: screenHeight / 2,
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
                      Padding(
                        padding: EdgeInsets.symmetric(
                            horizontal: screenWidth * 0.033,
                          vertical: screenHeight * 0.01
                        ),
                        child: const Text(
                          'Billing & Outlet',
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
                          horizontal: screenWidth * 0.05,
                          vertical: screenHeight * 0.013
                        ),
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
                          )
                        )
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