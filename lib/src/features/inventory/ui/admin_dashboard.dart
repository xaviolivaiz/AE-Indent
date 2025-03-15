import 'package:ae_indent/src/models/api_models/employee_data_model.dart';
import 'package:ae_indent/src/res/colors/app_colors.dart';
import 'package:ae_indent/src/res/custom_fonts.dart';
import 'package:ae_indent/src/utils/routes/routes_name.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

class AdminDashboard extends StatefulWidget {

  final Data data;

  const AdminDashboard({super.key, required this.data});

  @override
  State<AdminDashboard> createState() => _AdminDashboardState();
}

class _AdminDashboardState extends State<AdminDashboard> {

  int _selectedIndex = -1;
  final List<Map<String,String>> _widgetData = <Map<String, String>>[
    <String, String>{
      'image' : 'cash_in_hand.png',
      'name' : 'Cash in hand',
      'navigation' : RoutesName.cashInHandActivity
    },
    // <String, String>{
    //   'image' : 'add_outlet.png',
    //   'name' : 'Add Outlet',
    //   'navigation' : RoutesName.outletActivity
    // },
    // <String, String>{
    //   'image' : 'sales.png',
    //   'name' : 'Sales',
    //   'navigation' : RoutesName.saleDateActivity
    // },
    // <String, String>{
    //   'image' : 'add_product.png',
    //   'name' : 'Add Products',
    //   'navigation' : RoutesName.productsActivity
    // },
    <String, String>{
      'image' : 'outstanding_balance.png',
      'name' : 'OutStanding balance',
      'navigation' : RoutesName.outstandingBalanceActivity
    },
    <String, String>{
      'image' : 'update_product.png',
      'name' : 'Load',
      'navigation' : RoutesName.loadDateActivity
    },
    <String, String>{
      'image' : 'remaining_product.png',
      'name' : 'Remaining Products',
      'navigation' : RoutesName.remainingProductDateActivity
    }
  ];

  @override
  Widget build(BuildContext context) {

    return PopScope(
      canPop: false,
        onPopInvoked: (bool val)=> Navigator.pushNamed(context, RoutesName.adminHomeActivity),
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
          body: GridView.builder(
              padding: EdgeInsets.symmetric(
                  vertical: MediaQuery.sizeOf(context).height * 0.03,
                  horizontal: MediaQuery.sizeOf(context).width * 0.03
              ),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  childAspectRatio: 1.03
              ),
              itemCount: _widgetData.length,
              itemBuilder: (BuildContext context, int index){

                return GestureDetector(
                    onTap: (){

                      setState(() {

                        _selectedIndex = index;

                      });

                      Navigator.pushNamed(context, _widgetData[index]['navigation'].toString(), arguments: widget.data.empId.toString());

                    },
                    child: Container(
                        margin: EdgeInsets.symmetric(
                            horizontal: MediaQuery.sizeOf(context).width * 0.018,
                            vertical: MediaQuery.sizeOf(context).height * 0.013
                        ),
                        height: MediaQuery.sizeOf(context).height * 0.16,
                        decoration: _selectedIndex == index ?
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
                                  'assets/images/${_widgetData[index]['image']}',
                                  height: MediaQuery.sizeOf(context).height * 0.088
                              ),
                              Text(
                                  _widgetData[index]['name'].toString(),
                                  style: _selectedIndex == index ?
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
          )
      )
    );

  }

}