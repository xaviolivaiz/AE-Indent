import 'package:ae_indent/src/features/inventory/ui/inventory_layout.dart';
import 'package:ae_indent/src/features/outlet/bloc/outlet_bloc.dart';
import 'package:ae_indent/src/features/outlet/bloc/outlet_event.dart';
import 'package:ae_indent/src/features/outlet/bloc/outlet_state.dart';
import 'package:ae_indent/src/models/outlet_data_model.dart';
import 'package:ae_indent/src/res/colors/app_colors.dart';
import 'package:ae_indent/src/utils/routes/routes_name.dart';
import 'package:ae_indent/src/utils/utils.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:uuid/uuid.dart';

class AddOutlet extends StatefulWidget {
  const AddOutlet({super.key});

  @override
  State<AddOutlet> createState() => _AddOutletState();
}

class _AddOutletState extends State<AddOutlet> {

  final TextEditingController _name = TextEditingController();
  final TextEditingController _id = TextEditingController();
  final TextEditingController _location = TextEditingController();
  final TextEditingController _phoneNumber = TextEditingController();
  final FocusNode _nameFocus = FocusNode();
  final FocusNode _idFocus = FocusNode();
  final FocusNode _locationFocus = FocusNode();
  final FocusNode _phoneNumberFocus = FocusNode();
  final OutletBloc _outletBloc = OutletBloc();
  final Uuid _uuid = const Uuid();

  @override
  void dispose() {

    super.dispose();
    _name.dispose();
    _id.dispose();
    _location.dispose();
    _phoneNumber.dispose();
    _nameFocus.dispose();
    _idFocus.dispose();
    _locationFocus.dispose();
    _phoneNumberFocus.dispose();

  }

  @override
  Widget build(BuildContext context) {

    final double screenHeight = Utils.getActivityScreenHeight(context);
    final double screenWidth = Utils.getActivityScreenWidth(context);
    ScreenUtil.init(context);

    return InventoryLayout(
        child: BlocConsumer<OutletBloc, OutletState>(
          bloc: _outletBloc,
          listener: (BuildContext context, OutletState state){},
          builder: (BuildContext context, OutletState state){

            return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  SizedBox(
                      height: screenHeight * 0.03
                  ),
                  Padding(
                      padding: EdgeInsets.symmetric(
                          horizontal: screenWidth * 0.033,
                          vertical: screenHeight * 0.01
                      ),
                      child: Container(
                          width: double.infinity,
                          alignment: Alignment.centerLeft,
                          child: Text(
                              'Add outlet',
                              style: TextStyle(
                                  fontSize: 16.sp
                              )
                          )
                      )
                  ),
                  SizedBox(
                      height: screenHeight * 0.01
                  ),
                  Container(
                      height: screenHeight / 2.4,
                      width: double.infinity,
                      color: AppColors.addOutletBgColor,
                      alignment: Alignment.center,
                      child: Column(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: <Widget>[
                            Row(
                                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                                children: <Widget>[
                                  Container(
                                      width: screenWidth / 3,
                                      alignment: Alignment.center,
                                      child: Text(
                                          'Store Name',
                                          style: TextStyle(
                                              color: AppColors.whiteColor,
                                              fontSize: 14.sp
                                          )
                                      )
                                  ),
                                  SizedBox(
                                      width: screenWidth / 2.5,
                                      height: screenHeight * 0.055,
                                      child: TextFormField(
                                          controller: _name,
                                          focusNode: _nameFocus,
                                          keyboardType: TextInputType.text,
                                          textInputAction: TextInputAction.next,
                                          decoration: const InputDecoration(
                                              filled: true,
                                              fillColor: AppColors.inventoryBgColor,
                                              border: OutlineInputBorder(
                                                  borderSide: BorderSide(
                                                      color: AppColors.addOutletBgColor
                                                  )
                                              ),
                                              enabledBorder: OutlineInputBorder(
                                                  borderSide: BorderSide(
                                                      color: AppColors.addOutletBgColor
                                                  )
                                              ),
                                              focusedBorder: OutlineInputBorder(
                                                  borderSide: BorderSide(
                                                      color: AppColors.addOutletBgColor
                                                  )
                                              )
                                          ),
                                          onFieldSubmitted: (String val){

                                            Utils.fieldFocusChange(
                                                context: context,
                                                currentFocus: _nameFocus,
                                                nextFocus: _idFocus
                                            );

                                          }
                                      )
                                  )
                                ]
                            ),
                            Row(
                                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                                children: <Widget>[
                                  Container(
                                      width: screenWidth / 3,
                                      alignment: Alignment.center,
                                      child: Text(
                                          'Store Id',
                                          style: TextStyle(
                                              color: AppColors.whiteColor,
                                              fontSize: 14.sp
                                          )
                                      )
                                  ),
                                  SizedBox(
                                      width: screenWidth / 2.5,
                                      height: screenHeight * 0.055,
                                      child: TextFormField(
                                          controller: _id,
                                          focusNode: _idFocus,
                                          keyboardType: TextInputType.number,
                                          textInputAction: TextInputAction.next,
                                          textAlignVertical: TextAlignVertical.center,
                                          decoration: const InputDecoration(
                                              filled: true,
                                              fillColor: AppColors.inventoryBgColor,
                                              border: OutlineInputBorder(
                                                  borderSide: BorderSide(
                                                      color: AppColors.addOutletBgColor
                                                  )
                                              ),
                                              enabledBorder: OutlineInputBorder(
                                                  borderSide: BorderSide(
                                                      color: AppColors.addOutletBgColor
                                                  )
                                              ),
                                              focusedBorder: OutlineInputBorder(
                                                  borderSide: BorderSide(
                                                      color: AppColors.addOutletBgColor
                                                  )
                                              )
                                          ),
                                          onFieldSubmitted: (String val){

                                            Utils.fieldFocusChange(
                                                context: context,
                                                currentFocus: _idFocus,
                                                nextFocus: _locationFocus
                                            );

                                          }
                                      )
                                  )
                                ]
                            ),
                            Row(
                                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                                children: <Widget>[
                                  Container(
                                      width: screenWidth / 3,
                                      alignment: Alignment.center,
                                      child: Text(
                                          'Location',
                                          style: TextStyle(
                                              color: AppColors.whiteColor,
                                              fontSize: 14.sp
                                          )
                                      )
                                  ),
                                  SizedBox(
                                      width: screenWidth / 2.5,
                                      height: screenHeight * 0.055,
                                      child: TextFormField(
                                          controller: _location,
                                          focusNode: _locationFocus,
                                          keyboardType: TextInputType.text,
                                          textInputAction: TextInputAction.next,
                                          decoration: const InputDecoration(
                                              filled: true,
                                              fillColor: AppColors.inventoryBgColor,
                                              border: OutlineInputBorder(
                                                  borderSide: BorderSide(
                                                      color: AppColors.addOutletBgColor
                                                  )
                                              ),
                                              enabledBorder: OutlineInputBorder(
                                                  borderSide: BorderSide(
                                                      color: AppColors.addOutletBgColor
                                                  )
                                              ),
                                              focusedBorder: OutlineInputBorder(
                                                  borderSide: BorderSide(
                                                      color: AppColors.addOutletBgColor
                                                  )
                                              )
                                          ),
                                          onFieldSubmitted: (String val){

                                            Utils.fieldFocusChange(
                                                context: context,
                                                currentFocus: _locationFocus,
                                                nextFocus: _phoneNumberFocus
                                            );

                                          }
                                      )
                                  )
                                ]
                            ),
                            Row(
                                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                                children: <Widget>[
                                  Container(
                                      width: screenWidth / 3,
                                      alignment: Alignment.center,
                                      child: Text(
                                          'Phone Number',
                                          style: TextStyle(
                                              color: AppColors.whiteColor,
                                              fontSize: 14.sp
                                          )
                                      )
                                  ),
                                  SizedBox(
                                      width: screenWidth / 2.5,
                                      height: screenHeight * 0.055,
                                      child: TextFormField(
                                          controller: _phoneNumber,
                                          focusNode: _phoneNumberFocus,
                                          keyboardType: TextInputType.number,
                                          textInputAction: TextInputAction.done,
                                          decoration: const InputDecoration(
                                              filled: true,
                                              fillColor: AppColors.inventoryBgColor,
                                              border: OutlineInputBorder(
                                                  borderSide: BorderSide(
                                                      color: AppColors.addOutletBgColor
                                                  )
                                              ),
                                              enabledBorder: OutlineInputBorder(
                                                  borderSide: BorderSide(
                                                      color: AppColors.addOutletBgColor
                                                  )
                                              ),
                                              focusedBorder: OutlineInputBorder(
                                                  borderSide: BorderSide(
                                                      color: AppColors.addOutletBgColor
                                                  )
                                              )
                                          ),
                                          onFieldSubmitted: (String val) => _phoneNumberFocus.unfocus()
                                      )
                                  )
                                ]
                            ),
                            InkWell(
                              onTap: state is AddOutletLoadingState ? null : (){

                                if(_id.text.isEmpty || _name.text.isEmpty || _location.text.isEmpty || _phoneNumber.text.isEmpty){

                                  Utils.toastMessage(
                                      message: 'Fill all fields',
                                      bgColor: AppColors.errorBgColor
                                  );

                                }else{

                                  _idFocus.unfocus();
                                  _nameFocus.unfocus();
                                  _locationFocus.unfocus();
                                  _phoneNumberFocus.unfocus();

                                  final String docId = _uuid.v4();

                                  final Map<String,dynamic> data = OutletDataModel(
                                    id: docId,
                                    productId: _id.text,
                                    name: _name.text,
                                    mobile: _phoneNumber.text,
                                    products: '',
                                    location: _location.text
                                  ).toJson();

                                  _outletBloc.add(AddOutletEvent(
                                    docId: docId,
                                    data: data
                                  ));

                                  if(state is AddOutletSuccessState){

                                    _id.text = '';
                                    _name.text = '';
                                    _location.text = '';
                                    _phoneNumber.text = '';

                                  }

                                }

                              },
                                child: Container(
                                    width: screenWidth * 0.36,
                                    height: screenHeight * 0.066,
                                    alignment: Alignment.center,
                                    decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(33),
                                        color: AppColors.whiteColor
                                    ),
                                    child: state is AddOutletLoadingState ?
                                    const CircularProgressIndicator() :
                                    Text(
                                        'Submit',
                                        style: TextStyle(
                                            fontSize: 16.sp
                                        )
                                    )
                                )
                            )
                          ]
                      )
                  ),
                  SizedBox(
                      height: screenHeight * 0.018
                  ),
                  Center(
                    child: InkWell(
                      onTap: ()=> Navigator.pushNamed(context, RoutesName.addOutletProductActivity),
                      child: Container(
                        width: screenWidth * 0.36,
                        height: screenHeight * 0.066,
                        decoration: BoxDecoration(
                            color: AppColors.addOutletBgColor,
                            borderRadius: BorderRadius.circular(33)
                        ),
                        alignment: Alignment.center,
                        child: const Text(
                          'Add Product',
                          style: TextStyle(
                             color: AppColors.greyColor
                          )
                        )
                      )
                    )
                  ),
                  SizedBox(
                      height: screenHeight * 0.01
                  ),
                  state is AddOutletSuccessState ?
                  SizedBox(
                    width: double.infinity,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: <Widget>[
                        Image.asset(
                          'assets/images/ic_added.png'
                        ),
                        const Text(
                          'Store name added successfully',
                          style: TextStyle(
                            color: AppColors.addedColor
                          )
                        )
                      ]
                    )
                  ) :
                  const SizedBox(),
                  SizedBox(
                      height: screenHeight * 0.01
                  )
                ]
            );

          }
        )
    );

  }

}