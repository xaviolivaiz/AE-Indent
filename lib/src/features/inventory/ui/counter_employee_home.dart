import 'package:ae_indent/l10n/app_localization.dart';
import 'package:ae_indent/src/features/auth/bloc/auth_bloc.dart';
import 'package:ae_indent/src/features/auth/bloc/auth_event.dart';
import 'package:ae_indent/src/features/auth/bloc/auth_state.dart';
import 'package:ae_indent/src/features/employee/bloc/employee_bloc.dart';
import 'package:ae_indent/src/features/employee/bloc/employee_event.dart';
import 'package:ae_indent/src/features/employee/bloc/employee_state.dart';
import 'package:ae_indent/src/features/language/ui/select_language.dart';
import 'package:ae_indent/src/models/api_models/employee_data_model.dart';
import 'package:ae_indent/src/res/colors/app_colors.dart';
import 'package:ae_indent/src/res/components/appbar_widgets.dart';
import 'package:ae_indent/src/res/components/loading_button.dart';
import 'package:ae_indent/src/utils/routes/routes_name.dart';
import 'package:ae_indent/src/utils/utils.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:google_fonts/google_fonts.dart';

class CounterEmployeeHome extends StatefulWidget {
  const CounterEmployeeHome({super.key});

  @override
  State<CounterEmployeeHome> createState() => _CounterEmployeeHomeState();
}

class _CounterEmployeeHomeState extends State<CounterEmployeeHome> {

  final AppbarWidgets _appbarWidgets = AppbarWidgets();
  final EmployeeBloc _employeeBloc = EmployeeBloc();
  final AuthBloc _authBloc = AuthBloc();

  @override
  void initState() {

    super.initState();

    _employeeBloc.add(CounterSalesEmployeesFetchEvent());

  }

  @override
  Widget build(BuildContext context) {

    return PopScope(
        canPop: false,
        onPopInvokedWithResult: (bool val, Object? res)=> SystemChannels.platform.invokeMethod('SystemNavigator.pop'),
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

              return Scaffold(
                  appBar: AppBar(
                      leading: Center(
                          child: InkWell(
                              onTap: (){

                                showDialog(
                                    context: context,
                                    builder: (BuildContext dialogContext) {

                                      return const SelectLanguage();

                                    }
                                );

                              },
                              child: const FaIcon(
                                  FontAwesomeIcons.language,
                                  color: AppColors.primaryColor
                              )
                          )
                      ),
                      title: _appbarWidgets.appbarTitle(
                          title: AppLocalizations.of(context)!.home
                      ),
                      actions: <Widget>[
                        InkWell(
                            onTap: ()=> _authBloc.add(LogoutEvent()),
                            child: const Icon(
                                Icons.exit_to_app_outlined,
                                color: AppColors.errorBgColor
                            )
                        ),
                        SizedBox(
                            width: MediaQuery.sizeOf(context).width * 0.03
                        )
                      ],
                      centerTitle: true,
                      forceMaterialTransparency: true,
                      automaticallyImplyLeading: false
                  ),
                  body: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        SizedBox(
                            height: MediaQuery.sizeOf(context).height * 0.007
                        ),
                        BlocConsumer<EmployeeBloc,EmployeeState>(
                            bloc: _employeeBloc,
                            listenWhen: (EmployeeState previous, EmployeeState current) => current is EmployeeActionState,
                            buildWhen: (EmployeeState previous, EmployeeState current) => current is !EmployeeActionState,
                            listener: (BuildContext context, EmployeeState state){

                              if(state is FailureToastState){

                                Utils.flushBarMessage(
                                    title: AppLocalizations.of(context)!.error,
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

                                  return SizedBox(
                                      height: MediaQuery.sizeOf(context).height / 2.5,
                                      child: ListView.builder(
                                          padding: EdgeInsets.symmetric(
                                              vertical: MediaQuery.sizeOf(context).height * 0.01,
                                              horizontal: MediaQuery.sizeOf(context).width * 0.05
                                          ),
                                          shrinkWrap: true,
                                          itemCount: successState.items.data!.length,
                                          itemBuilder: (BuildContext context, int index){

                                            final Data items = successState.items.data![index];

                                            return GestureDetector(
                                                onTap: ()=> Navigator.pushNamed(context, RoutesName.counterSalesEmployeeDashboardActivity, arguments: items),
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
                                      )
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
                  ),
                  bottomNavigationBar: BottomAppBar(
                      color: Colors.transparent,
                      height: MediaQuery.sizeOf(context).height * 0.1,
                      child: LoadingButton(
                          title: AppLocalizations.of(context)!.dashboard,
                          btnWidth: double.infinity,
                          btnHeight: MediaQuery.sizeOf(context).height * 0.066,
                          onPressed: ()=> Navigator.pushNamed(context, RoutesName.counterEmployeeDashboardActivity)
                      )
                  )
              );

            }
        )
    );

  }

}