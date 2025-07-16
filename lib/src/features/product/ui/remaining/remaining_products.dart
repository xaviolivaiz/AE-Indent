import 'package:ae_indent/l10n/app_localization.dart';
import 'package:ae_indent/src/features/product/bloc/load_bloc.dart';
import 'package:ae_indent/src/features/product/bloc/load_event.dart';
import 'package:ae_indent/src/features/product/bloc/load_state.dart';
import 'package:ae_indent/src/features/product/bloc/remaining_products_bloc.dart';
import 'package:ae_indent/src/features/product/bloc/remaining_products_event.dart';
import 'package:ae_indent/src/features/product/bloc/remaining_products_state.dart';
import 'package:ae_indent/src/models/api_models/add_stock_model.dart';
import 'package:ae_indent/src/models/api_models/remaining_products_data_model.dart';
import 'package:ae_indent/src/res/colors/app_colors.dart';
import 'package:ae_indent/src/res/components/appbar_widgets.dart';
import 'package:ae_indent/src/utils/date_format.dart';
import 'package:ae_indent/src/utils/utils.dart';
import 'package:animated_toggle_switch/animated_toggle_switch.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:table_calendar/table_calendar.dart';

class RemainingProducts extends StatefulWidget {

  final String empId;
  final String assignedEmail;

  const RemainingProducts({super.key, required this.empId, required this.assignedEmail});

  @override
  State<RemainingProducts> createState() => _RemainingProductsState();
}

class _RemainingProductsState extends State<RemainingProducts> {

  final AppbarWidgets _appbarWidgets = AppbarWidgets();
  final RemainingProductsBloc _remainingProductsBloc = RemainingProductsBloc();
  final TextEditingController _search = TextEditingController();
  final FocusNode _searchFocus = FocusNode();
  final LoadBloc _loadBloc = LoadBloc();

  @override
  void initState() {

    super.initState();

    _remainingProductsBloc.add(RemainingProductsInitialFetchEvent(
      date: DateFormat.changeDateFormat(DateTime.now().toString().split(' ').first),
      shift: '1',
      empId: widget.empId,
      assignedEmail: widget.assignedEmail
    ));

    _search.addListener(() {

      if(_search.text == ''){

        _remainingProductsBloc.add(RemainingProductsInitialFetchEvent(
            date: DateFormat.changeDateFormat(_remainingProductsBloc.chosenDate.toString().split(' ').first),
            shift: _remainingProductsBloc.shift.toString(),
            empId: widget.empId,
          assignedEmail: widget.assignedEmail
        ));

      }else{

        _remainingProductsBloc.add(SearchRemainingProductEvent(
            date: _remainingProductsBloc.chosenDate,
            shift: _remainingProductsBloc.shift,
            empId: widget.empId,
            keyword: _search.text,
            assignedEmail: widget.assignedEmail
        ));

      }

    });

  }

  @override
  void dispose() {

    super.dispose();

    _search.dispose();
    _searchFocus.dispose();

  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
        backgroundColor: AppColors.whiteColor,
        appBar: AppBar(
            surfaceTintColor: AppColors.whiteColor,
            backgroundColor: AppColors.whiteColor,
            leading: _appbarWidgets.leadingBackButton(
                onPressed: ()=> Navigator.pop(context)
            ),
            title: _appbarWidgets.appbarTitle(
                title: AppLocalizations.of(context)!.remainingProducts
            ),
            centerTitle: true,
          actions: <Widget>[
            BlocConsumer<RemainingProductsBloc,RemainingProductsState>(
                bloc: _remainingProductsBloc,
                listener: (BuildContext context, RemainingProductsState state){},
                builder: (BuildContext context, RemainingProductsState state){

                  switch(state.runtimeType){

                    case RemainingProductsLoadingState:
                      return const Center(
                          child: CircularProgressIndicator(
                              color: AppColors.primaryColor
                          )
                      );

                    case RemainingProductsSuccessState:
                      final RemainingProductsSuccessState successState = state as RemainingProductsSuccessState;
                      return BlocConsumer<LoadBloc,LoadState>(
                          bloc: _loadBloc,
                          buildWhen: (LoadState previous, LoadState current) => current is !LoadActionState,
                          listener: (BuildContext context, LoadState state){

                            if(state is LoadSuccessNavigationState){

                              _remainingProductsBloc.add(RemainingProductsInitialFetchEvent(
                                  date: DateFormat.changeDateFormat(DateTime.now().toString().split(' ').first),
                                  shift: '1',
                                  empId: widget.empId,
                                assignedEmail: widget.assignedEmail
                              ));

                            }

                            if(state is LoadFailureToastState){

                              Utils.flushBarMessage(
                                  title: AppLocalizations.of(context)!.error,
                                  message: AppLocalizations.of(context)!.productNotAdded,
                                  context: context,
                                  bgColor: AppColors.errorBgColor
                              );

                            }

                          },
                          builder: (BuildContext context, LoadState state){

                            return InkWell(
                              onTap: (){

                                for(int i=0; i<successState.items.data!.length; i++){

                                  final Map<String,dynamic> data = AddStockModel(
                                      productId: successState.items.data![i].id,
                                      imageUrl: successState.items.data![i].imageUrl,
                                      productPrice: successState.items.data![i].productPrice,
                                      productDetails: successState.items.data![i].productDetails,
                                      productCategory: successState.items.data![i].productCategory,
                                      productName: successState.items.data![i].productName,
                                      quantity: successState.items.data![i].quantity.toString(),
                                      maximumQuantity: successState.items.data![i].quantity.toString(),
                                      ownerId: _remainingProductsBloc.ownerId
                                  ).toJson();

                                  _loadBloc.add(
                                      AddStockEvent(
                                          data: data
                                      )
                                  );

                                }

                              },
                              child: const Icon(
                                Icons.repeat,
                                color: AppColors.primaryColor
                              )
                            );

                          }
                      );

                    case RemainingProductsErrorState:
                      return Center(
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
              width: MediaQuery.sizeOf(context).width * 0.05
            )
          ]
        ),
        body: Padding(
            padding: EdgeInsets.symmetric(
                horizontal: MediaQuery.sizeOf(context).width * 0.05,
                vertical: MediaQuery.sizeOf(context).height * 0.033
            ),
            child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  BlocConsumer<RemainingProductsBloc,RemainingProductsState>(
                      bloc: _remainingProductsBloc,
                      listener: (BuildContext context, RemainingProductsState state){},
                      builder: (BuildContext context, RemainingProductsState state){

                        return Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: <Widget>[
                              Container(
                                  decoration: BoxDecoration(
                                      color: AppColors.whiteColor,
                                      borderRadius: BorderRadius.circular(10),
                                      boxShadow: <BoxShadow>[
                                        BoxShadow(
                                            color: AppColors.calenderShadowColor.withOpacity(0.2),
                                            offset: const Offset(0, 3),
                                            blurRadius: 23
                                        )
                                      ]
                                  ),
                                  child: TableCalendar<dynamic>(
                                      calendarFormat: CalendarFormat.twoWeeks,
                                      daysOfWeekVisible: false,
                                      onDaySelected: (DateTime date, DateTime events){

                                        _remainingProductsBloc.add(FetchRemainingProductEvent(
                                            date: date,
                                            shift: _remainingProductsBloc.shift,
                                            empId: widget.empId
                                        ));

                                      },
                                      currentDay: _remainingProductsBloc.chosenDate,
                                      focusedDay: DateTime.now(),
                                      firstDay: DateTime(2023),
                                      lastDay: DateTime(2222)
                                  )
                              ),
                              SizedBox(
                                  height: MediaQuery.sizeOf(context).height * 0.022
                              ),
                              AnimatedToggleSwitch<int>.size(
                                  borderWidth: 1,
                                  indicatorSize: Size.fromWidth(MediaQuery.sizeOf(context).width * 0.16),
                                  height: MediaQuery.sizeOf(context).height * 0.033,
                                  current: _remainingProductsBloc.shift,
                                  style: ToggleStyle(
                                      borderColor: AppColors.blackColor.withOpacity(0.2),
                                      indicatorColor: AppColors.primaryColor,
                                      backgroundColor: AppColors.whiteColor
                                  ),
                                  customIconBuilder: (BuildContext context, StyledToggleProperties<int> local, GlobalToggleProperties<int> global){

                                    return Container(
                                        padding: EdgeInsets.symmetric(
                                            horizontal: MediaQuery.sizeOf(context).width * 0.01
                                        ),
                                        child: Text(
                                            '${AppLocalizations.of(context)!.shift} ${local.index + 1}',
                                            style: GoogleFonts.inter(
                                                fontSize: local.index == global.currentIndex ? 9.sp : 11.sp,
                                                fontWeight: FontWeight.w400,
                                                color: local.index == global.currentIndex ? AppColors.whiteColor : AppColors.blackColor
                                            )
                                        )
                                    );

                                  },
                                  values: const <int>[1,2],
                                  onChanged: (int val){

                                    _remainingProductsBloc.add(FetchRemainingProductEvent(
                                        date: _remainingProductsBloc.chosenDate,
                                        shift: val,
                                        empId: widget.empId
                                    ));

                                  }
                              )
                            ]
                        );

                      }
                  ),
                  Container(
                      margin: EdgeInsets.symmetric(
                          vertical: MediaQuery.sizeOf(context).height * 0.022
                      ),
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
                              border: const OutlineInputBorder(
                                  borderRadius: BorderRadius.all(
                                      Radius.circular(8)
                                  ),
                                  borderSide: BorderSide(
                                      color: AppColors.outlineBorderColor,
                                      width: 1.3
                                  )
                              ),
                              enabledBorder: const OutlineInputBorder(
                                  borderRadius: BorderRadius.all(
                                      Radius.circular(8)
                                  ),
                                  borderSide: BorderSide(
                                      color: AppColors.outlineBorderColor,
                                      width: 1.3
                                  )
                              ),
                              focusedBorder: const OutlineInputBorder(
                                  borderRadius: BorderRadius.all(
                                      Radius.circular(8)
                                  ),
                                  borderSide: BorderSide(
                                      color: AppColors.outlineBorderColor,
                                      width: 1.3
                                  )
                              )
                          )
                      )
                  ),
                  BlocConsumer<RemainingProductsBloc,RemainingProductsState>(
                      bloc: _remainingProductsBloc,
                      listener: (BuildContext context, RemainingProductsState state){},
                      builder: (BuildContext context, RemainingProductsState state){

                        switch(state.runtimeType){

                          case RemainingProductsLoadingState:
                            return const Center(
                                child: CircularProgressIndicator(
                                    color: AppColors.primaryColor
                                )
                            );

                          case RemainingProductsSuccessState:
                            final RemainingProductsSuccessState successState = state as RemainingProductsSuccessState;
                            return Expanded(
                                child: ListView.builder(
                                    shrinkWrap: true,
                                    itemCount: successState.items.data!.length,
                                    padding: EdgeInsets.symmetric(
                                        vertical: MediaQuery.sizeOf(context).height * 0.013
                                    ),
                                    itemBuilder: (BuildContext context, int index){

                                      final Data listValue = successState.items.data![index];

                                      return Padding(
                                          padding: EdgeInsets.symmetric(
                                              vertical: MediaQuery.sizeOf(context).height * 0.018
                                          ),
                                          child: ListTile(
                                              tileColor: AppColors.outletBgColor,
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
                                                              listValue.imageUrl.toString()
                                                          )
                                                      )
                                                  )
                                              ),
                                              title: Text(
                                                  listValue.productName.toString(),
                                                  style: GoogleFonts.inter(
                                                      fontSize: 14.sp,
                                                      fontWeight: FontWeight.w700,
                                                      color: AppColors.primaryColor
                                                  )
                                              ),
                                              subtitle: Text(
                                                  listValue.productDetails.toString(),
                                                  style: GoogleFonts.inter(
                                                      fontSize: 12.sp,
                                                      fontWeight: FontWeight.w400,
                                                      color: AppColors.blackColor
                                                  )
                                              ),
                                              trailing: Wrap(
                                                crossAxisAlignment: WrapCrossAlignment.center,
                                                children: <Widget>[
                                                  InkWell(
                                                    onTap: (){

                                                      final Map<String,dynamic> data = AddStockModel(
                                                          productId: successState.items.data![index].id,
                                                          imageUrl: successState.items.data![index].imageUrl,
                                                          productPrice: successState.items.data![index].productPrice,
                                                          productDetails: successState.items.data![index].productDetails,
                                                          productCategory: successState.items.data![index].productCategory,
                                                          productName: successState.items.data![index].productName,
                                                          quantity: successState.items.data![index].quantity.toString(),
                                                          maximumQuantity: successState.items.data![index].quantity.toString(),
                                                          ownerId: _remainingProductsBloc.ownerId
                                                      ).toJson();

                                                      _loadBloc.add(
                                                          AddStockEvent(
                                                              data: data
                                                          )
                                                      );

                                                    },
                                                    child: const Icon(
                                                        Icons.repeat,
                                                        color: AppColors.primaryColor
                                                    ),
                                                  ),
                                                  Container(
                                                    margin: EdgeInsets.only(
                                                      left: MediaQuery.sizeOf(context).width * 0.02
                                                    ),
                                                      alignment: Alignment.center,
                                                      decoration: BoxDecoration(
                                                          color: AppColors.primaryColor,
                                                          borderRadius: BorderRadius.circular(8)
                                                      ),
                                                      width: MediaQuery.sizeOf(context).width * 0.25,
                                                      height: MediaQuery.sizeOf(context).height * 0.04,
                                                      child: Text(
                                                          '${AppLocalizations.of(context)!.remaining} ${listValue.maxQuantity}',
                                                          style: GoogleFonts.inter(
                                                              fontSize: 11.sp,
                                                              fontWeight: FontWeight.w500,
                                                              color: AppColors.whiteColor
                                                          )
                                                      )
                                                  )
                                                ]
                                              )
                                          )
                                      );

                                    }
                                )
                            );

                          case RemainingProductsErrorState:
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
    );

  }

}