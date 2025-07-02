import 'package:ae_indent/l10n/app_localization.dart';
import 'package:ae_indent/src/features/auth/bloc/auth_bloc.dart';
import 'package:ae_indent/src/features/auth/bloc/auth_event.dart';
import 'package:ae_indent/src/features/auth/bloc/auth_state.dart';
import 'package:ae_indent/src/features/inventory/bloc/inventory_bloc.dart';
import 'package:ae_indent/src/features/inventory/bloc/inventory_event.dart';
import 'package:ae_indent/src/features/inventory/bloc/inventory_state.dart';
import 'package:ae_indent/src/res/colors/app_colors.dart';
import 'package:ae_indent/src/res/custom_fonts.dart';
import 'package:ae_indent/src/utils/routes/routes_name.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

class CounterEmployeeDashboard extends StatefulWidget {
  const CounterEmployeeDashboard({super.key});

  @override
  State<CounterEmployeeDashboard> createState() => _CounterEmployeeDashboardState();
}

class _CounterEmployeeDashboardState extends State<CounterEmployeeDashboard> {

  final AuthBloc _authBloc = AuthBloc();
  final InventoryBloc _inventoryBloc = InventoryBloc();

  @override
  void initState() {

    super.initState();

    _authBloc.add(FetchSavedUsersEvent());

  }

  @override
  Widget build(BuildContext context) {

    final List<Map<String,String>> widgetData = <Map<String, String>>[
      <String, String>{
        'image' : 'outstanding_balance.png',
        'name' : AppLocalizations.of(context)!.cashInHand,
        'navigation' : RoutesName.employeeCounterCashInHandActivity
      },
      <String, String>{
        'image' : 'cash_in_hand.png',
        'name' : AppLocalizations.of(context)!.billing,
        'navigation' : RoutesName.counterBillingOutletsActivity
      },
      <String, String>{
        'image' : 'sales.png',
        'name' : AppLocalizations.of(context)!.outStandingBalance,
        'navigation' : RoutesName.counterEmployeeOutstandingBalanceActivity
      },
      <String, String>{
        'image' : 'remaining_product.png',
        'name' : AppLocalizations.of(context)!.purchasedProducts,
        'navigation' : RoutesName.counterPurchasedOutletsActivity
      }
    ];

    return PopScope(
        canPop: false,
        onPopInvokedWithResult: (bool val, Object? res)=> Navigator.pushNamed(context, RoutesName.counterEmployeeHomeActivity),
        child: BlocConsumer<AuthBloc,AuthState>(
            bloc: _authBloc,
            listenWhen: (AuthState previous, AuthState current) => current is AuthActionState,
            buildWhen: (AuthState previous, AuthState current) => current is !AuthActionState,
            listener: (BuildContext context, AuthState state){

              if(state is LogoutSuccessNavigationState){

                Navigator.pushNamed(context, RoutesName.loginActivity);

              }

            },
            builder: (BuildContext context, AuthState state){

              switch(state.runtimeType){

                case FetchingSavedUsersState:
                  return const Scaffold(
                      backgroundColor: AppColors.whiteColor,
                      body: CircularProgressIndicator()
                  );

                case FetchedSavedUsersState:

                  final FetchedSavedUsersState successData = state as FetchedSavedUsersState;

                  return Scaffold(
                      backgroundColor: AppColors.whiteColor,
                      appBar: AppBar(
                          toolbarHeight: MediaQuery.sizeOf(context).height * 0.11,
                          backgroundColor: AppColors.primaryColor,
                          automaticallyImplyLeading: false,
                          centerTitle: false,
                          leading: Padding(
                              padding: const EdgeInsets.all(8),
                              child: successData.items.image == null ?
                              const CircleAvatar(
                                  backgroundImage: AssetImage(
                                      'assets/images/user_profile.png'
                                  )
                              ) :
                              CircleAvatar(
                                  backgroundImage: CachedNetworkImageProvider(
                                      successData.items.image.toString()
                                  )
                              )
                          ),
                          title: Text(
                              '${AppLocalizations.of(context)!.hi}, ${successData.items.name} 👋',
                              style: TextStyle(
                                  fontSize: 16.sp,
                                  fontFamily: CustomFonts.airbnbCerealWBk,
                                  fontWeight: FontWeight.w400,
                                  color: AppColors.whiteColor
                              )
                          ),
                          actions: <Widget>[
                            InkWell(
                                onTap: ()=> _authBloc.add(LogoutEvent()),
                                child: const Icon(
                                    Icons.exit_to_app_outlined,
                                    color: AppColors.whiteColor
                                )
                            ),
                            SizedBox(
                                width: MediaQuery.sizeOf(context).width * 0.03
                            )
                          ],
                          shape: const RoundedRectangleBorder(
                              borderRadius: BorderRadius.vertical(
                                  bottom: Radius.circular(22)
                              )
                          )
                      ),
                      body: BlocConsumer<InventoryBloc,InventoryState>(
                          bloc: _inventoryBloc,
                          listenWhen: (InventoryState previous, InventoryState current) => current is InventoryActionState,
                          buildWhen: (InventoryState previous, InventoryState current) => current is !InventoryActionState,
                          listener: (BuildContext context, InventoryState state){

                            if(state is SelectedCounterEmployeeDashboardIndexState){

                              if(!bool.parse(successData.items.isShift.toString())){

                                if(_inventoryBloc.selectedCounterEmployeeDashboardIndex == 0){

                                  Navigator.pushNamed(context, RoutesName.employeeCounterCashInHandActivity, arguments: successData.items.empId.toString());

                                }else if(_inventoryBloc.selectedEmployeeDashboardIndex == 1){

                                  Navigator.pushNamed(context, RoutesName.counterBillingOutletsActivity);

                                }else{

                                  Navigator.pushNamed(context, widgetData[_inventoryBloc.selectedCounterEmployeeDashboardIndex]['navigation'].toString(), arguments: successData.items.empId.toString());

                                }

                              }else{

                                Navigator.pushNamed(context, widgetData[_inventoryBloc.selectedCounterEmployeeDashboardIndex]['navigation'].toString(), arguments: successData.items.empId.toString());

                              }

                            }

                          },
                          builder: (BuildContext context, InventoryState state){

                            return ListView.builder(
                                padding: EdgeInsets.symmetric(
                                    vertical: MediaQuery.sizeOf(context).height * 0.03,
                                    horizontal: MediaQuery.sizeOf(context).width * 0.03
                                ),
                                itemCount: widgetData.length,
                                itemBuilder: (BuildContext context, int index){

                                  return GestureDetector(
                                      onTap: ()=> _inventoryBloc.add(SelectedCounterEmployeeDashboardIndexEvent(
                                          index: index
                                      )),
                                      child: Container(
                                          margin: EdgeInsets.symmetric(
                                              horizontal: MediaQuery.sizeOf(context).width / 4.5,
                                              vertical: MediaQuery.sizeOf(context).height * 0.013
                                          ),
                                          height: MediaQuery.sizeOf(context).height * 0.16,
                                          decoration: _inventoryBloc.selectedEmployeeDashboardIndex == index ?
                                          BoxDecoration(
                                              color: AppColors.primaryColor,
                                              borderRadius: BorderRadius.circular(8)
                                          ) :
                                          BoxDecoration(
                                              color: AppColors.whiteColor,
                                              boxShadow: <BoxShadow>[
                                                BoxShadow(
                                                    color: AppColors.blackColor.withOpacity(0.2),
                                                    offset: const Offset(0, 1),
                                                    blurRadius: 5
                                                )
                                              ],
                                              borderRadius: BorderRadius.circular(8),
                                              border: Border.all(
                                                  color: AppColors.blackColor.withOpacity(0.1)
                                              )
                                          ),
                                          child: Column(
                                              mainAxisAlignment: MainAxisAlignment.spaceAround,
                                              children: <Widget>[
                                                Image.asset(
                                                    'assets/images/${widgetData[index]['image']}',
                                                    height: MediaQuery.sizeOf(context).height * 0.088
                                                ),
                                                Text(
                                                    widgetData[index]['name'].toString(),
                                                    style: _inventoryBloc.selectedCounterEmployeeDashboardIndex == index ?
                                                    GoogleFonts.inter(
                                                        fontSize: 13.sp,
                                                        fontWeight: FontWeight.w800,
                                                        color: AppColors.whiteColor
                                                    ) :
                                                    GoogleFonts.inter(
                                                        fontSize: 13.sp,
                                                        fontWeight: FontWeight.w400,
                                                        color: AppColors.blackColor
                                                    )
                                                )
                                              ]
                                          )
                                      )
                                  );

                                }
                            );

                          }
                      )
                  );

                case FetchSavedUsersErrorState:
                  return const Scaffold(
                      backgroundColor: AppColors.whiteColor,
                      body: CircularProgressIndicator()
                  );

                default:
                  return const Scaffold(
                      backgroundColor: AppColors.whiteColor,
                      body: CircularProgressIndicator()
                  );

              }

            }
        )
    );

  }

}