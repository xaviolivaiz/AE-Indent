import 'package:ae_indent/src/features/product/bloc/category_bloc.dart';
import 'package:ae_indent/src/features/product/bloc/category_event.dart';
import 'package:ae_indent/src/features/product/bloc/category_state.dart';
import 'package:ae_indent/src/features/product/bloc/load_bloc.dart';
import 'package:ae_indent/src/features/product/bloc/load_event.dart';
import 'package:ae_indent/src/features/product/bloc/load_state.dart';
import 'package:ae_indent/src/features/product/bloc/product_state.dart';
import 'package:ae_indent/src/models/api_models/load_products_data_model.dart' as load_model;
import 'package:ae_indent/src/res/colors/app_colors.dart';
import 'package:ae_indent/src/res/components/appbar_widgets.dart';
import 'package:ae_indent/src/res/data_urls/api_urls.dart';
import 'package:ae_indent/src/utils/extensions.dart';
import 'package:ae_indent/src/utils/routes/routes_name.dart';
import 'package:ae_indent/src/utils/utils.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_swipe_action_cell/core/cell.dart';
import 'package:google_fonts/google_fonts.dart';

class Load extends StatefulWidget {

  final String empId;

  const Load({super.key, required this.empId});

  @override
  State<Load> createState() => _LoadState();
}

class _LoadState extends State<Load> {

  final AppbarWidgets _appbarWidgets = AppbarWidgets();
  final LoadBloc _loadBloc = LoadBloc();
  final CategoryBloc _categoryBloc = CategoryBloc();

  @override
  void initState() {

    super.initState();

    _categoryBloc.add(CategoryInitialFetchEvent());
    _loadBloc.add(LoadProductsFetchEvent(
        category: 'All',
      empId: widget.empId
    ));

  }

  @override
  Widget build(BuildContext context) {

    return PopScope(
      onPopInvoked: (bool val)=> Navigator.pushNamed(context, RoutesName.adminDashboardActivity),
      child: BlocConsumer<LoadBloc,LoadState>(
          bloc: _loadBloc,
          buildWhen: (LoadState previous, LoadState current) => current is !LoadActionState,
          listener: (BuildContext context , LoadState state){

            if(state is LoadSuccessNavigationState){

              Navigator.pushNamed(context, RoutesName.loadActivity, arguments: widget.empId.toString());

            }

            if(state is LoadFailureToastState){

              Utils.flushBarMessage(
                  title: 'Error',
                  message: 'Product not added',
                  context: context,
                  bgColor: AppColors.errorBgColor
              );

            }

          },
          builder: (BuildContext context, LoadState state){

            return Scaffold(
                backgroundColor: AppColors.whiteColor,
                appBar: AppBar(
                    leading: _appbarWidgets.leadingBackButton(
                        onPressed: ()=> Navigator.pushNamed(context, RoutesName.adminDashboardActivity)
                    ),
                    title: _appbarWidgets.appbarTitle(
                        title: 'Load'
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
                              BlocConsumer<CategoryBloc,CategoryState>(
                                  bloc: _categoryBloc,
                                  listener: (BuildContext context, CategoryState state){},
                                  builder: (BuildContext context, CategoryState state){

                                    switch(state.runtimeType){

                                      case CategoryLoadingState:
                                        return const Center(
                                            child: CircularProgressIndicator()
                                        );

                                      case CategorySuccessState:
                                        final CategorySuccessState successState = state as CategorySuccessState;
                                        return Container(
                                            decoration: BoxDecoration(
                                                borderRadius: BorderRadius.circular(8),
                                                border: Border.all(
                                                    color: AppColors.blackColor.withOpacity(0.2)
                                                )
                                            ),
                                            width: double.infinity,
                                            height: MediaQuery.sizeOf(context).height * 0.07,
                                            alignment: Alignment.center,
                                            child: DropdownButton<String>(
                                                padding: const EdgeInsets.symmetric(
                                                    horizontal: 20
                                                ),
                                                borderRadius: BorderRadius.circular(8),
                                                underline: const SizedBox(),
                                                dropdownColor: AppColors.primaryColor,
                                                isDense: true,
                                                isExpanded: true,
                                                icon: const Icon(
                                                    Icons.keyboard_arrow_down
                                                ),
                                                style: TextStyle(
                                                    fontWeight: FontWeight.w400,
                                                    fontSize: 12.00.sp,
                                                    color: AppColors.blackColor
                                                ),
                                                hint: Text(
                                                    'Category',
                                                    style: TextStyle(
                                                        fontWeight: FontWeight.w400,
                                                        fontSize: 12.00.sp,
                                                        color: AppColors.blackColor
                                                    )
                                                ),
                                                items: successState.items.data!.map<DropdownMenuItem<String>>((String val){

                                                  return DropdownMenuItem<String>(
                                                      value: val,
                                                      child: Text(
                                                          val
                                                      )
                                                  );

                                                }).toList(),
                                                onChanged: (String? val)=> _loadBloc.add(LoadProductsFetchEvent(
                                                    category: val.toString(),
                                                  empId: widget.empId
                                                ))
                                            )
                                        );

                                      case ProductErrorState:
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
                              Padding(
                                  padding: EdgeInsets.symmetric(
                                      vertical: MediaQuery.sizeOf(context).height * 0.015
                                  ),
                                  child: Divider(
                                      color: AppColors.blackColor.withOpacity(0.2)
                                  )
                              ),
                              BlocConsumer<LoadBloc,LoadState>(
                                  bloc: _loadBloc,
                                  listener: (BuildContext context, LoadState state){},
                                  builder: (BuildContext context, LoadState state){

                                    switch(state.runtimeType){

                                      case ProductLoadingState:
                                        return const Center(
                                            child: CircularProgressIndicator()
                                        );

                                      case LoadProductsSuccessState:
                                        final LoadProductsSuccessState successState = state as LoadProductsSuccessState;
                                        return ListView.builder(
                                            shrinkWrap: true,
                                            physics: const NeverScrollableScrollPhysics(),
                                            itemCount: successState.items.data!.length,
                                            itemBuilder: (BuildContext context, int index){

                                              final load_model.Data listValue = successState.items.data![index];

                                              return Padding(
                                                  padding: EdgeInsets.symmetric(
                                                      vertical: MediaQuery.sizeOf(context).height * 0.013
                                                  ),
                                                  child: SwipeActionCell(
                                                    key: ObjectKey(index),
                                                      trailingActions: <SwipeAction>[
                                                        SwipeAction(
                                                            icon: const Icon(
                                                              Icons.delete_forever,
                                                              color: AppColors.errorBgColor
                                                            ),
                                                            onTap: (CompletionHandler handler) async => _loadBloc.add(DeleteLoadProductEvent(
                                                                id: listValue.id.toString()
                                                            )),
                                                            color: AppColors.deleteBgColor
                                                        )
                                                      ],
                                                    child: ListTile(
                                                        leading: Container(
                                                            width: MediaQuery.sizeOf(context).width * 0.13,
                                                            height: double.infinity,
                                                            padding: EdgeInsets.symmetric(
                                                                vertical: MediaQuery.sizeOf(context).height * 0.01
                                                            ),
                                                            decoration: BoxDecoration(
                                                                borderRadius: BorderRadius.circular(8),
                                                                color: AppColors.productImageBgColor,
                                                              image: DecorationImage(
                                                                fit: BoxFit.cover,
                                                                  image: CachedNetworkImageProvider(
                                                                      '${ApiUrls.imageUrl}${listValue.imageUrl}'
                                                                  )
                                                              )
                                                            )
                                                        ),
                                                        title: Text(
                                                            listValue.productName.toString(),
                                                            style: GoogleFonts.inter(
                                                                fontSize: 12.sp,
                                                                fontWeight: FontWeight.w400,
                                                                color: AppColors.blackColor
                                                            )
                                                        ),
                                                        subtitle: RichText(
                                                          text: TextSpan(
                                                            text: listValue.productDetails,
                                                              style: GoogleFonts.inter(
                                                                  fontSize: 16.sp,
                                                                  fontWeight: FontWeight.w700,
                                                                  color: AppColors.primaryColor
                                                              ),
                                                            children: <InlineSpan>[
                                                              TextSpan(
                                                                text: ' ${int.parse(listValue.productPrice.toString()).inRupeesFormat()}',
                                                                  style: GoogleFonts.inter(
                                                                      fontSize: 12.sp,
                                                                      fontWeight: FontWeight.w400,
                                                                      color: AppColors.primaryColor
                                                                  )
                                                              )
                                                            ]
                                                          )
                                                        ),
                                                        trailing: Container(
                                                            decoration: BoxDecoration(
                                                              color: AppColors.greenColor,
                                                                borderRadius: BorderRadius.circular(8),
                                                                border: Border.all(
                                                                    color: AppColors.outlineBorderColor,
                                                                    width: 1.3
                                                                )
                                                            ),
                                                            width: MediaQuery.sizeOf(context).width * 0.18,
                                                            alignment: Alignment.center,
                                                            height: MediaQuery.sizeOf(context).height * 0.05,
                                                            child: Text(
                                                                listValue.quantity.toString(),
                                                                style: GoogleFonts.inter(
                                                                    color: AppColors.whiteColor,
                                                                    fontWeight: FontWeight.w500,
                                                                    fontSize: 11.sp
                                                                )
                                                            )
                                                        )
                                                    )
                                                  )
                                              );

                                            }
                                        );

                                      case ProductErrorState:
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
                )
            );

          }
      )
    );

  }

}