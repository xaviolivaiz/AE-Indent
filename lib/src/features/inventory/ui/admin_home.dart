import 'package:ae_indent/src/features/employee/bloc/employee_bloc.dart';
import 'package:ae_indent/src/features/employee/bloc/employee_event.dart';
import 'package:ae_indent/src/features/employee/bloc/employee_state.dart';
import 'package:ae_indent/src/models/api_models/employee_data_model.dart';
import 'package:ae_indent/src/res/colors/app_colors.dart';
import 'package:ae_indent/src/res/components/appbar_widgets.dart';
import 'package:ae_indent/src/res/components/loading_button.dart';
import 'package:ae_indent/src/res/data_urls/api_urls.dart';
import 'package:ae_indent/src/utils/routes/routes_name.dart';
import 'package:ae_indent/src/utils/utils.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

class AdminHome extends StatefulWidget {
  const AdminHome({super.key});

  @override
  State<AdminHome> createState() => _AdminHomeState();
}

class _AdminHomeState extends State<AdminHome> {

  final AppbarWidgets _appbarWidgets = AppbarWidgets();
  final EmployeeBloc _employeeBloc = EmployeeBloc();

  @override
  void initState() {

    super.initState();

    _employeeBloc.add(RecentEmployeeFetchEvent());

  }

  @override
  Widget build(BuildContext context) {

    return PopScope(
        onPopInvoked: (bool val)=> SystemChannels.platform.invokeMethod('SystemNavigator.pop'),
        child: Scaffold(
            appBar: AppBar(
                title: _appbarWidgets.appbarTitle(
                    title: 'Home'
                ),
                centerTitle: true,
                forceMaterialTransparency: true
            ),
          body: BlocConsumer<EmployeeBloc,EmployeeState>(
              bloc: _employeeBloc,
              listenWhen: (EmployeeState previous, EmployeeState current) => current is EmployeeActionState,
              buildWhen: (EmployeeState previous, EmployeeState current) => current is !EmployeeActionState,
              listener: (BuildContext context, EmployeeState state){

                if(state is FailureToastState){

                  Utils.flushBarMessage(
                      title: 'Error',
                      message: state.message,
                      context: context,
                      bgColor: AppColors.errorBgColor
                  );

                }

              },
              builder: (BuildContext context, EmployeeState state){

                switch(state.runtimeType){

                  case EmployeeLoadingState:
                    return const Center(
                        child: CircularProgressIndicator()
                    );

                  case EmployeeSuccessState:

                    final EmployeeSuccessState successState = state as EmployeeSuccessState;

                    return ListView.builder(
                        padding: EdgeInsets.symmetric(
                            vertical: MediaQuery.sizeOf(context).height * 0.01,
                            horizontal: MediaQuery.sizeOf(context).width * 0.05
                        ),
                        shrinkWrap: true,
                        itemCount: successState.items.data!.length,
                        itemBuilder: (BuildContext context, int index){

                          final Data items = successState.items.data![index];

                          return InkWell(
                              onTap: ()=> Navigator.pushNamed(context, RoutesName.editEmployeeActivity, arguments: items),
                              child: Card(
                                  margin: EdgeInsets.symmetric(
                                      vertical: MediaQuery.sizeOf(context).height * 0.013
                                  ),
                                  color: AppColors.outletBgColor,
                                  elevation: 0,
                                  child: ListTile(
                                      tileColor: AppColors.outletBgColor,
                                      leading: CircleAvatar(
                                          backgroundImage: CachedNetworkImageProvider(
                                              '${ApiUrls.imageUrl}${items.image}'
                                          )
                                      ),
                                      title: Text(
                                          items.name.toString(),
                                          style: GoogleFonts.inter(
                                              fontSize: 12.sp,
                                              fontWeight: FontWeight.w400,
                                              color: AppColors.blackColor
                                          )
                                      )
                                  )
                              )
                          );

                        }
                    );

                  case EmployeeErrorState:
                    return const Center(
                        child: Text(
                            'something went wrong'
                        )
                    );

                  default:
                    return Container();

                }

              }
          ),
          bottomNavigationBar: BottomAppBar(
            color: Colors.transparent,
            height: MediaQuery.sizeOf(context).height / 2.8,
            child: Column(
                children: <Widget>[
                  LoadingButton(
                      title: 'Add Outlet',
                      btnWidth: double.infinity,
                      btnHeight: MediaQuery.sizeOf(context).height * 0.055,
                      onPressed: ()=> Navigator.pushNamed(context, RoutesName.addOutletActivity)
                  ),
                  SizedBox(
                      height: MediaQuery.sizeOf(context).height * 0.018
                  ),
                  LoadingButton(
                      title: 'Add Product',
                      btnWidth: double.infinity,
                      btnHeight: MediaQuery.sizeOf(context).height * 0.055,
                      onPressed: ()=> Navigator.pushNamed(context, RoutesName.addProductActivity)
                  ),
                  SizedBox(
                      height: MediaQuery.sizeOf(context).height * 0.018
                  ),
                  LoadingButton(
                      title: 'Add Employee',
                      btnWidth: double.infinity,
                      btnHeight: MediaQuery.sizeOf(context).height * 0.055,
                      onPressed: ()=> Navigator.pushNamed(context, RoutesName.addEmployeeActivity)
                  ),
                  SizedBox(
                      height: MediaQuery.sizeOf(context).height * 0.018
                  ),
                  LoadingButton(
                      title: 'Delete Employee',
                      btnWidth: double.infinity,
                      bgColor: AppColors.deleteBtnBgColor,
                      btnHeight: MediaQuery.sizeOf(context).height * 0.055,
                      onPressed: ()=> Navigator.pushNamed(context, RoutesName.employeesActivity)
                  )
                ]
            )
          )
        )
    );

  }

}