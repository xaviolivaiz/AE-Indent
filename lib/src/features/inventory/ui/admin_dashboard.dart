import 'package:ae_indent/src/features/auth/bloc/auth_bloc.dart';
import 'package:ae_indent/src/features/auth/bloc/auth_event.dart';
import 'package:ae_indent/src/features/auth/bloc/auth_state.dart';
import 'package:ae_indent/src/res/colors/app_colors.dart';
import 'package:ae_indent/src/res/custom_fonts.dart';
import 'package:ae_indent/src/utils/routes/routes_name.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

class AdminDashboard extends StatefulWidget {

  final String empId;

  const AdminDashboard({super.key, required this.empId});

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
    <String, String>{
      'image' : 'add_outlet.png',
      'name' : 'Add Outlet',
      'navigation' : RoutesName.outletActivity
    },
    <String, String>{
      'image' : 'sales.png',
      'name' : 'Sales',
      'navigation' : RoutesName.saleDateActivity
    },
    <String, String>{
      'image' : 'add_product.png',
      'name' : 'Add Products',
      'navigation' : RoutesName.productsActivity
    },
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
  final AuthBloc _authBloc = AuthBloc();

  @override
  void initState() {

    super.initState();

    // _authBloc.add(FetchSavedUsersEvent());

  }

  @override
  Widget build(BuildContext context) {

    // return PopScope(
    //   onPopInvoked: (bool val)=> SystemChannels.platform.invokeMethod('SystemNavigator.pop'),
    //   child: BlocConsumer<AuthBloc,AuthState>(
    //       bloc: _authBloc,
    //       listenWhen: (AuthState previous, AuthState current) => current is AuthActionState,
    //       buildWhen: (AuthState previous, AuthState current) => current is !AuthActionState,
    //       listener: (BuildContext context, AuthState state){
    //
    //         if(state is LogoutSuccessNavigationState){
    //
    //           Navigator.pushNamed(context, RoutesName.loginActivity);
    //
    //         }
    //
    //       },
    //       builder: (BuildContext context, AuthState state){
    //
    //         switch(state.runtimeType){
    //
    //           case FetchingSavedUsersState:
    //             return const Scaffold(
    //                 backgroundColor: AppColors.whiteColor,
    //                 body: CircularProgressIndicator()
    //             );
    //
    //           case FetchedSavedUsersState:
    //
    //             final FetchedSavedUsersState successData = state as FetchedSavedUsersState;
    //
    //             return Scaffold(
    //                 backgroundColor: AppColors.whiteColor,
    //                 appBar: AppBar(
    //                     toolbarHeight: MediaQuery.sizeOf(context).height * 0.11,
    //                     backgroundColor: AppColors.primaryColor,
    //                     automaticallyImplyLeading: false,
    //                     centerTitle: false,
    //                     leading: const Padding(
    //                       padding: EdgeInsets.all(8),
    //                       child: CircleAvatar(
    //                           backgroundImage: AssetImage(
    //                               'assets/images/user_profile.png'
    //                           )
    //                       )
    //                     ),
    //                     title: Text(
    //                         'Hi, ${successData.items.name} 👋',
    //                         style: TextStyle(
    //                             fontSize: 16.sp,
    //                             fontFamily: CustomFonts.airbnbCerealWBk,
    //                             fontWeight: FontWeight.w400,
    //                             color: AppColors.whiteColor
    //                         )
    //                     ),
    //                     actions: <Widget>[
    //                       InkWell(
    //                         onTap: ()=> _authBloc.add(LogoutEvent()),
    //                         child: const Icon(
    //                           Icons.exit_to_app_outlined,
    //                           color: AppColors.whiteColor
    //                         )
    //                       ),
    //                       SizedBox(
    //                           width: MediaQuery.sizeOf(context).width * 0.03
    //                       )
    //                     ],
    //                     shape: const RoundedRectangleBorder(
    //                         borderRadius: BorderRadius.vertical(
    //                             bottom: Radius.circular(22)
    //                         )
    //                     )
    //                 ),
    //                 body: GridView.builder(
    //                     padding: EdgeInsets.symmetric(
    //                         vertical: MediaQuery.sizeOf(context).height * 0.03,
    //                         horizontal: MediaQuery.sizeOf(context).width * 0.03
    //                     ),
    //                     gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
    //                         crossAxisCount: 2,
    //                         childAspectRatio: 1.03
    //                     ),
    //                     itemCount: _widgetData.length,
    //                     itemBuilder: (BuildContext context, int index){
    //
    //                       return GestureDetector(
    //                           onTap: (){
    //
    //                             setState(() {
    //
    //                               _selectedIndex = index;
    //
    //                             });
    //
    //                             Navigator.pushNamed(context, _widgetData[index]['navigation'].toString());
    //
    //                           },
    //                           child: Container(
    //                               margin: EdgeInsets.symmetric(
    //                                   horizontal: MediaQuery.sizeOf(context).width * 0.018,
    //                                   vertical: MediaQuery.sizeOf(context).height * 0.013
    //                               ),
    //                               height: MediaQuery.sizeOf(context).height * 0.16,
    //                               decoration: _selectedIndex == index ?
    //                               BoxDecoration(
    //                                   color: AppColors.primaryColor,
    //                                   borderRadius: BorderRadius.circular(8)
    //                               ) :
    //                               BoxDecoration(
    //                                   color: AppColors.whiteColor,
    //                                   boxShadow: <BoxShadow>[
    //                                     BoxShadow(
    //                                         color: AppColors.blackColor.withOpacity(0.2),
    //                                         offset: const Offset(0, 1),
    //                                         blurRadius: 5
    //                                     )
    //                                   ],
    //                                   borderRadius: BorderRadius.circular(8),
    //                                   border: Border.all(
    //                                       color: AppColors.blackColor.withOpacity(0.1)
    //                                   )
    //                               ),
    //                               child: Column(
    //                                   mainAxisAlignment: MainAxisAlignment.spaceAround,
    //                                   children: <Widget>[
    //                                     Image.asset(
    //                                         'assets/images/${_widgetData[index]['image']}',
    //                                         height: MediaQuery.sizeOf(context).height * 0.088
    //                                     ),
    //                                     Text(
    //                                         _widgetData[index]['name'].toString(),
    //                                         style: _selectedIndex == index ?
    //                                         GoogleFonts.inter(
    //                                             fontSize: 13.sp,
    //                                             fontWeight: FontWeight.w800,
    //                                             color: AppColors.whiteColor
    //                                         ) :
    //                                         GoogleFonts.inter(
    //                                             fontSize: 13.sp,
    //                                             fontWeight: FontWeight.w400,
    //                                             color: AppColors.blackColor
    //                                         )
    //                                     )
    //                                   ]
    //                               )
    //                           )
    //                       );
    //
    //                     }
    //                 )
    //             );
    //
    //           case FetchSavedUsersErrorState:
    //             return const Scaffold(
    //                 backgroundColor: AppColors.whiteColor,
    //                 body: CircularProgressIndicator()
    //             );
    //
    //           default:
    //             return const Scaffold(
    //                 backgroundColor: AppColors.whiteColor,
    //                 body: CircularProgressIndicator()
    //             );
    //
    //         }
    //
    //       }
    //   )
    // );

    return PopScope(
        onPopInvoked: (bool val)=> Navigator.pushNamed(context, RoutesName.adminHomeActivity),
        child: Scaffold(
            backgroundColor: AppColors.whiteColor,
            appBar: AppBar(
                toolbarHeight: MediaQuery.sizeOf(context).height * 0.11,
                backgroundColor: AppColors.primaryColor,
                automaticallyImplyLeading: false,
                centerTitle: false,
                leading: const Padding(
                    padding: EdgeInsets.all(8),
                    child: CircleAvatar(
                        backgroundImage: AssetImage(
                            'assets/images/user_profile.png'
                        )
                    )
                ),
                title: Text(
                    'Hi, 👋',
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

                        Navigator.pushNamed(context, _widgetData[index]['navigation'].toString(), arguments: widget.empId);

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