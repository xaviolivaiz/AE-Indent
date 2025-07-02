import 'package:ae_indent/l10n/app_localization.dart';
import 'package:ae_indent/src/features/employee/bloc/employee_bloc.dart';
import 'package:ae_indent/src/features/employee/bloc/employee_event.dart';
import 'package:ae_indent/src/features/employee/bloc/employee_state.dart';
import 'package:ae_indent/src/models/api_models/employee_data_model.dart';
import 'package:ae_indent/src/res/colors/app_colors.dart';
import 'package:ae_indent/src/res/components/appbar_widgets.dart';
import 'package:ae_indent/src/utils/routes/routes_name.dart';
import 'package:ae_indent/src/utils/utils.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:google_fonts/google_fonts.dart';

class Employees extends StatefulWidget {
  const Employees({super.key});

  @override
  State<Employees> createState() => _EmployeesState();
}

class _EmployeesState extends State<Employees> {

  final AppbarWidgets _appbarWidgets = AppbarWidgets();
  final TextEditingController _search = TextEditingController();
  final FocusNode _searchFocus = FocusNode();
  final EmployeeBloc _employeeBloc = EmployeeBloc();

  @override
  void initState() {

    super.initState();

    _employeeBloc.add(EmployeeFetchEvent());

    _search.addListener(() {

      if(_search.text == ''){

        _employeeBloc.add(EmployeeFetchEvent());

      }else{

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
        canPop: false,
      onPopInvokedWithResult: (bool val, Object? res)=> Navigator.pushNamed(context, RoutesName.adminHomeActivity),
      child: Scaffold(
        backgroundColor: AppColors.whiteColor,
        appBar: AppBar(
            leading: _appbarWidgets.leadingBackButton(
                onPressed: ()=> Navigator.pushNamed(context, RoutesName.adminHomeActivity)
            ),
            title: _appbarWidgets.appbarTitle(
                title: AppLocalizations.of(context)!.searchEmployees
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
                                hintText: AppLocalizations.of(context)!.search,
                                hintStyle: GoogleFonts.inter(
                                    color: AppColors.outlineBorderColor,
                                    fontWeight: FontWeight.w400,
                                    fontSize: 12.sp
                                ),
                                border: outlinedBorder,
                                enabledBorder: outlinedBorder,
                                focusedBorder: outlinedBorder
                            )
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

                          }

                          if(state is FailureToastState){

                            Utils.flushBarMessage(
                                title: AppLocalizations.of(context)!.error,
                                message: state.message,
                                context: context,
                                bgColor: AppColors.errorBgColor
                            );

                          }

                          if(state is DeleteEmployeeErrorState){

                            Utils.flushBarMessage(
                                title: AppLocalizations.of(context)!.error,
                                message: AppLocalizations.of(context)!.employeeNotDeleted,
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
                                      bottom: MediaQuery.sizeOf(context).height * 0.05
                                  ),
                                  shrinkWrap: true,
                                  physics: const NeverScrollableScrollPhysics(),
                                  itemCount: successState.items.data!.length,
                                  itemBuilder: (BuildContext context, int index){

                                    final Data items = successState.items.data![index];

                                    return InkWell(
                                        onTap: (){

                                          if(items.isShift ?? true){

                                            Navigator.pushNamed(context, RoutesName.adminDashboardActivity, arguments: items);

                                          }else{

                                            Navigator.pushNamed(context, RoutesName.counterAdminDashboardActivity, arguments: items);

                                          }

                                        },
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
                                                        items.image.toString()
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
        )
      )
    );

  }

}