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
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:google_fonts/google_fonts.dart';

class DeleteEmployee extends StatefulWidget {
  const DeleteEmployee({super.key});

  @override
  State<DeleteEmployee> createState() => _DeleteEmployeeState();
}

class _DeleteEmployeeState extends State<DeleteEmployee> {

  final AppbarWidgets _appbarWidgets = AppbarWidgets();
  final TextEditingController _search = TextEditingController();
  final FocusNode _searchFocus = FocusNode();
  final EmployeeBloc _employeeBloc = EmployeeBloc();

  @override
  void initState() {

    super.initState();

    _employeeBloc.add(EmployeeFetchEvent());

    _search.addListener(() {

      if(_search.text != ''){

        _employeeBloc.add(SearchEmployeeEvent(
            keyword: _search.text
        ));

      }

    });

  }

  @override
  void dispose() {

    super.dispose();

    _search.dispose();

  }

  @override
  Widget build(BuildContext context) {

    const OutlineInputBorder outlinedBorder = OutlineInputBorder(
        borderRadius: BorderRadius.all(
            Radius.circular(8)
        ),
        borderSide: BorderSide(
            color: AppColors.outlineBorderColor,
            width: 1.3
        )
    );

    return PopScope(
        onPopInvoked: (bool val)=> Navigator.pushNamed(context, RoutesName.adminHomeActivity),
        child: Scaffold(
            backgroundColor: AppColors.whiteColor,
            appBar: AppBar(
                leading: _appbarWidgets.leadingBackButton(
                    onPressed: ()=> Navigator.pushNamed(context, RoutesName.adminHomeActivity)
                ),
                title: _appbarWidgets.appbarTitle(
                    title: 'Delete Employee'
                ),
                centerTitle: true,
                forceMaterialTransparency: true
            ),
            body: SingleChildScrollView(
                child: Padding(
                    padding: EdgeInsets.symmetric(
                        vertical: MediaQuery.sizeOf(context).height * 0.01,
                        horizontal: MediaQuery.sizeOf(context).width * 0.05
                    ),
                    child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: <Widget>[
                          SizedBox(
                              height: MediaQuery.sizeOf(context).height * 0.03
                          ),
                          SizedBox(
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
                                      hintText: 'Search',
                                      hintStyle: GoogleFonts.inter(
                                          color: AppColors.outlineBorderColor,
                                          fontWeight: FontWeight.w400,
                                          fontSize: 12.sp
                                      ),
                                      border: outlinedBorder,
                                      enabledBorder: outlinedBorder,
                                      focusedBorder: outlinedBorder
                                  ),
                                  onFieldSubmitted: (String val){}
                              )
                          ),
                          SizedBox(
                              height: MediaQuery.sizeOf(context).height * 0.03
                          ),
                          BlocConsumer<EmployeeBloc,EmployeeState>(
                              bloc: _employeeBloc,
                              listenWhen: (EmployeeState previous, EmployeeState current) => current is EmployeeActionState,
                              buildWhen: (EmployeeState previous, EmployeeState current) => current is !EmployeeActionState,
                              listener: (BuildContext context, EmployeeState state){

                                if(state is SuccessNavigationState){

                                  Navigator.pushNamed(context, RoutesName.employeesActivity);

                                  Utils.flushBarMessage(
                                      title: 'Success',
                                      message: 'Employee deleted',
                                      context: context,
                                      bgColor: AppColors.errorBgColor
                                  );

                                }

                                if(state is FailureToastState){

                                  Utils.flushBarMessage(
                                      title: 'Error',
                                      message: state.message,
                                      context: context,
                                      bgColor: AppColors.errorBgColor
                                  );

                                }

                                if(state is DeleteEmployeeErrorState){

                                  Utils.flushBarMessage(
                                      title: 'Error',
                                      message: 'employee not deleted',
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
                                        padding: EdgeInsets.only(
                                            bottom: MediaQuery.sizeOf(context).height * 0.13
                                        ),
                                        shrinkWrap: true,
                                        physics: const NeverScrollableScrollPhysics(),
                                        itemCount: successState.items.data!.length,
                                        itemBuilder: (BuildContext context, int index){

                                          final Data items = successState.items.data![index];

                                          return Card(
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
                                                  ),
                                                  trailing: InkWell(
                                                      onTap: (){

                                                        showDialog(
                                                            context: context,
                                                            builder: (BuildContext context) {

                                                              return StatefulBuilder(
                                                                  builder: (BuildContext context, StateSetter setState) {

                                                                    return AlertDialog(
                                                                        title: Text(
                                                                            'Are you sure you want to delete employee?',
                                                                            textAlign: TextAlign.center,
                                                                            style: GoogleFonts.inter(
                                                                                fontWeight: FontWeight.w500,
                                                                                fontSize: 12.sp
                                                                            )
                                                                        ),
                                                                        content: Row(
                                                                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                                            children: <Widget>[
                                                                              LoadingButton(
                                                                                  title: 'Delete',
                                                                                  btnWidth: MediaQuery.sizeOf(context).width / 3.5,
                                                                                  btnHeight: MediaQuery.sizeOf(context).height * 0.045,
                                                                                  loading: state is DeleteEmployeeLoadingState ? true : false,
                                                                                  bgColor: AppColors.deleteBtnBgColor,
                                                                                  onPressed: ()=> _employeeBloc.add(
                                                                                      DeleteEmployeeEvent(
                                                                                          id: items.id.toString()
                                                                                      )
                                                                                  )
                                                                              ),
                                                                              // Spacer(),
                                                                              LoadingButton(
                                                                                  title: 'Close',
                                                                                  btnWidth: MediaQuery.sizeOf(context).width / 3.5,
                                                                                  btnHeight: MediaQuery.sizeOf(context).height * 0.045,
                                                                                  onPressed: ()=> Navigator.pop(context)
                                                                              )
                                                                            ]
                                                                        )
                                                                    );

                                                                  }
                                                              );

                                                            }
                                                        );

                                                      },
                                                      child: SvgPicture.asset(
                                                          'assets/images/ic_delete.svg'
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
                          )
                        ]
                    )
                )
            ),
            floatingActionButton: FloatingActionButton(
                splashColor: AppColors.whiteColor,
                backgroundColor: AppColors.whiteColor,
                onPressed: ()=> Navigator.pushNamed(context, RoutesName.addEmployeeActivity),
                child: SvgPicture.asset(
                    'assets/images/add_circle.svg'
                )
            )
        )
    );

  }

}