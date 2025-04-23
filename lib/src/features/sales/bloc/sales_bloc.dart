import 'dart:async';

import 'package:ae_indent/src/features/product/repository/outlet_pending_repository.dart';
import 'package:ae_indent/src/features/sales/bloc/sales_event.dart';
import 'package:ae_indent/src/features/sales/bloc/sales_state.dart';
import 'package:ae_indent/src/features/sales/repository/sales_repository.dart';
import 'package:ae_indent/src/models/api_models/add_sale_response_model.dart';
import 'package:ae_indent/src/models/api_models/sales_filter_model.dart';
import 'package:ae_indent/src/models/api_models/sales_outlet_detail_model.dart';
import 'package:ae_indent/src/models/api_models/sales_outlet_product_detail_model.dart';
import 'package:bloc/bloc.dart';
import 'package:firebase_analytics/firebase_analytics.dart';

class SalesBloc extends Bloc<SalesEvent,SalesState>{

  final SalesRepository _salesRepository = SalesRepository();
  final OutletPendingRepository _outletPendingRepository = OutletPendingRepository();

  SalesBloc() : super(SalesInitialState()){
    on<DatePickedEvent>(_datePickedEvent);
    on<AddSalesEvent>(_addSalesEvent);
    on<SalesFilteredProductEvent>(_salesFilteredProductEvent);
    on<SalesOutletDetailEvent>(_salesOutletDetailEvent);
    on<SalesOutletProductDetailEvent>(_salesOutletProductDetailEvent);
  }

  DateTime _chosenDate = DateTime.now();
  double _cashTotal = 0;
  double _balance = 0;
  double _totalDetailValue = 0;

  DateTime get chosenDate => _chosenDate;
  double get cashTotal => _cashTotal;
  double get balance => _balance;
  double get totalDetailValue => _totalDetailValue;

  FutureOr<void> _datePickedEvent(DatePickedEvent event, Emitter<SalesState> emit) async {

    _chosenDate = event.dateTime;

    emit(DateSelectedState());

  }

  FutureOr<void> _addSalesEvent(AddSalesEvent event, Emitter<SalesState> emit) async {

    emit(AddSalesLoadingState());

    await _outletPendingRepository.updateOutletPending(
        data: <String, dynamic>{
          'outlet' : event.data.outletName,
          'pending' : event.data.balance,
          'emp_id' : event.data.empId
        }
    );

    final AddSaleResponseModel response = await _salesRepository.addSale(
        data: event.data.toJson()
    );

    if(bool.parse(response.status.toString()) == true){

      await FirebaseAnalytics.instance.logEvent(
          name: 'billed = ${event.data}'
      );

      emit(AddSalesSuccessState());
      emit(SalesSuccessNavigationState());

    }else{

      emit(AddSalesErrorState());
      emit(SalesFailureToastState(
          message: response.message.toString()
      ));

    }

  }

  FutureOr<void> _salesFilteredProductEvent(SalesFilteredProductEvent event, Emitter<SalesState> emit) async {

    emit(SalesFilteredProductLoadingState());

    _cashTotal = 0;
    _balance = 0;

    try{

      final SalesFilterModel response = await _salesRepository.fetchSalesFilter(event.data);

      for(int i=0; i<response.data!.length; i++){

        _cashTotal += double.parse(response.data![i].cash.toString());
        _balance += double.parse(response.data![i].balance.toString());

      }

      emit(SalesFilteredProductSuccessState(
          items: response
      ));

    }catch(e){

      emit(SalesFilteredProductErrorState(
          message: e.toString()
      ));

    }

  }

  FutureOr<void> _salesOutletDetailEvent(SalesOutletDetailEvent event, Emitter<SalesState> emit) async {

    emit(SalesOutletDetailLoadingState());

    _cashTotal = 0;
    _balance = 0;

    try{

      final SalesOutletDetailModel response = await _salesRepository.salesOutletDetail(event.outletName, event.empId);

      for(int i=0; i<response.data!.length; i++){

        _cashTotal += double.parse(response.data![i].cash.toString());
        _balance += double.parse(response.data![i].balance.toString());

      }

      emit(SalesOutletDetailSuccessState(
          items: response
      ));

    }catch(e){

      emit(SalesOutletDetailErrorState(
          message: e.toString()
      ));

    }

  }

  FutureOr<void> _salesOutletProductDetailEvent(SalesOutletProductDetailEvent event, Emitter<SalesState> emit) async {

    emit(SalesOutletProductDetailLoadingState());

    _totalDetailValue = 0;

    try{

      final Map<String,String> data = <String, String>{
        'outlet' : event.outletName,
        'date' : event.date,
        'shift' : event.shift
      };

      final SalesOutletProductDetailModel response = await _salesRepository.salesOutletProductDetail(data);

      for(int i=0; i<response.data!.length; i++){

        _totalDetailValue += int.parse(response.data![i].quantity.toString()) * double.parse(response.data![i].productPrice.toString());

      }

      emit(SalesOutletProductDetailSuccessState(
          items: response
      ));

    }catch(e){

      emit(SalesOutletProductDetailErrorState(
          message: e.toString()
      ));
      emit(SalesFailureToastState(
          message: e.toString()
      ));

    }

  }

}