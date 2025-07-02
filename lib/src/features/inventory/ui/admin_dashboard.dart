import 'package:ae_indent/l10n/app_localization.dart';
import 'package:ae_indent/src/features/inventory/bloc/inventory_bloc.dart';
import 'package:ae_indent/src/features/inventory/bloc/inventory_event.dart';
import 'package:ae_indent/src/features/inventory/bloc/inventory_state.dart';
import 'package:ae_indent/src/models/api_models/employee_data_model.dart';
import 'package:ae_indent/src/res/colors/app_colors.dart';
import 'package:ae_indent/src/res/custom_fonts.dart';
import 'package:ae_indent/src/utils/routes/routes_name.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

class AdminDashboard extends StatefulWidget {

  final Data data;

  const AdminDashboard({super.key, required this.data});

  @override
  State<AdminDashboard> createState() => _AdminDashboardState();
}

class _AdminDashboardState extends State<AdminDashboard> {

  final InventoryBloc _inventoryBloc = InventoryBloc();

  @override
  Widget build(BuildContext context) {

    final List<Map<String,String>> widgetData = <Map<String, String>>[
      <String, String>{
        'image' : 'cash_in_hand.png',
        'name' : AppLocalizations.of(context)!.cashInHand,
        'navigation' : RoutesName.cashInHandActivity
      },
      <String, String>{
        'image' : 'outstanding_balance.png',
        'name' : AppLocalizations.of(context)!.outStandingBalance,
        'navigation' : RoutesName.outstandingBalanceActivity
      },
      <String, String>{
        'image' : 'update_product.png',
        'name' : AppLocalizations.of(context)!.load,
        'navigation' : RoutesName.loadDateActivity
      },
      <String, String>{
        'image' : 'remaining_product.png',
        'name' : AppLocalizations.of(context)!.remainingProducts,
        'navigation' : RoutesName.remainingProductActivity
      }
    ];

    return PopScope(
      canPop: false,
        onPopInvokedWithResult: (bool val, Object? res)=> Navigator.pushNamed(context, RoutesName.adminHomeActivity),
      child: Scaffold(
          backgroundColor: AppColors.whiteColor,
          appBar: AppBar(
              toolbarHeight: MediaQuery.sizeOf(context).height * 0.11,
              backgroundColor: AppColors.primaryColor,
              automaticallyImplyLeading: false,
              centerTitle: false,
              title: InkWell(
                  onTap: ()=> Navigator.pushNamed(context, RoutesName.editEmployeeActivity, arguments: widget.data),
                  child: Text(
                      widget.data.name.toString(),
                      style: TextStyle(
                          fontSize: 22.sp,
                          fontFamily: CustomFonts.airbnbCerealWBk,
                          fontWeight: FontWeight.bold,
                          color: AppColors.whiteColor
                      )
                  )
              ),
              actions: <Widget>[
                InkWell(
                    onTap: ()=> Navigator.pushNamed(context, RoutesName.adminHomeActivity),
                    child: const Icon(
                        Icons.home,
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

                if(state is SelectedAdminDashboardIndexState){

                  if(_inventoryBloc.selectedAdminDashboardIndex == 2 || _inventoryBloc.selectedAdminDashboardIndex == 3){

                    Navigator.pushNamed(context, widgetData[_inventoryBloc.selectedAdminDashboardIndex]['navigation'].toString(), arguments: <String>[widget.data.empId.toString(), widget.data.assignedTo.toString()]);

                  }else{

                    Navigator.pushNamed(context, widgetData[_inventoryBloc.selectedAdminDashboardIndex]['navigation'].toString(), arguments: widget.data.empId.toString());

                  }

                }

              },
              builder: (BuildContext context, InventoryState state){

                return ListView.builder(
                    padding: EdgeInsets.symmetric(
                        vertical: MediaQuery.sizeOf(context).height * 0.03,
                        horizontal: MediaQuery.sizeOf(context).width * 0.03
                    ),
                    // gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    //     crossAxisCount: 2,
                    //     childAspectRatio: 1.03
                    // ),
                    itemCount: widgetData.length,
                    itemBuilder: (BuildContext context, int index){

                      return GestureDetector(
                          onTap: ()=> _inventoryBloc.add(SelectedAdminDashboardIndexEvent(
                              index: index
                          )),
                          child: Container(
                              margin: EdgeInsets.symmetric(
                                  horizontal: MediaQuery.sizeOf(context).width / 4.5,
                                  // horizontal: MediaQuery.sizeOf(context).width * 0.018,
                                  vertical: MediaQuery.sizeOf(context).height * 0.013
                              ),
                              height: MediaQuery.sizeOf(context).height * 0.16,
                              decoration: _inventoryBloc.selectedAdminDashboardIndex == index ?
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
                                        style: _inventoryBloc.selectedAdminDashboardIndex == index ?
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
      )
    );

  }

}