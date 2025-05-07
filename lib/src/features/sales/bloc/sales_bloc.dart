import 'dart:async';

import 'package:ae_indent/src/features/product/repository/outlet_pending_repository.dart';
import 'package:ae_indent/src/features/sales/bloc/sales_event.dart';
import 'package:ae_indent/src/features/sales/bloc/sales_state.dart';
import 'package:ae_indent/src/features/sales/repository/sales_repository.dart';
import 'package:ae_indent/src/models/api_models/add_sale_response_model.dart';
import 'package:ae_indent/src/models/api_models/outlets_pending_model.dart' as outlet_pending;
import 'package:ae_indent/src/models/api_models/sales_filter_model.dart' as sales_filter;
import 'package:ae_indent/src/models/api_models/sales_outlet_detail_model.dart';
import 'package:ae_indent/src/models/api_models/sales_outlet_product_detail_model.dart';
import 'package:ae_indent/src/utils/date_format.dart';
import 'package:ae_indent/src/utils/utils.dart';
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
    on<SalesProductEvent>(_salesProductEvent);
    on<SearchSalesProductEvent>(_searchSalesProductEvent);
  }

  DateTime _chosenDate = DateTime.now();
  double _cashTotal = 0;
  double _balance = 0;
  double _totalBalance = 0;
  List<sales_filter.Data> _filteredData = <sales_filter.Data>[];
  DateTime _salesFilterChosenDate = DateTime.now();
  int _salesFilterShift = 1;

  DateTime get chosenDate => _chosenDate;
  double get cashTotal => _cashTotal;
  double get balance => _balance;
  double get totalBalance => _totalBalance;
  List<sales_filter.Data> get filteredData => _filteredData;
  DateTime get salesFilterChosenDate => _salesFilterChosenDate;
  int get salesFilterShift => _salesFilterShift;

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

      _filteredData = <sales_filter.Data>[];
      _salesFilterChosenDate = event.date;
      _salesFilterShift = event.shift;

      final sales_filter.SalesFilterModel response = await _salesRepository.fetchSalesFilter(
          <String, String>{
            'date' : DateFormat.changeDateFormat(event.date.toString().split(' ').first),
            'shift' : event.shift.toString(),
            'emp_id' : event.empId
          }
      );

      final List<String> outlets = <String>[];

      for(int i=0; i<response.data!.length; i++){

        if(outlets.contains(response.data![i].outletName.toString())){

          final int index = Utils.getIndexOfFilteredData(response.data![i].outletName.toString(), _filteredData);

          _filteredData[index].cash = (double.parse(_filteredData[index].cash.toString()) + double.parse(response.data![i].cash.toString())).toString();
          _filteredData[index].balance = (double.parse(_filteredData[index].balance.toString()) + double.parse(response.data![i].balance.toString())).toString();

        }else{

          _filteredData.add(response.data![i]);
          outlets.add(response.data![i].outletName.toString());

        }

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

    try{

      final Map<String,String> data = <String, String>{
        'outlet' : event.outletName,
        'date' : event.date,
        'shift' : event.shift
      };

      final SalesOutletProductDetailModel response = await _salesRepository.salesOutletProductDetail(data);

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

  FutureOr<void> _salesProductEvent(SalesProductEvent event, Emitter<SalesState> emit) async {

    emit(SalesProductLoadingState());

    _totalBalance = 0;

    try{

      final List<sales_filter.Data> salesData = <sales_filter.Data>[];

      final sales_filter.SalesFilterModel response = await _salesRepository.fetchSales(event.empId);

      final outlet_pending.OutletsPendingModel items = await _outletPendingRepository.fetchAllOutletPending(<String, String>{
        'emp_id' : event.empId
      });

      final List<String> outlets = <String>[];

      for (final sales_filter.Data item in response.data!) {

        for(int i=0; i<items.data!.length; i++){

          if(!outlets.contains(item.outletName.toString())){

            if(items.data![i].outlet.toString() == item.outletName.toString()){

              outlets.add(item.outletName.toString());

              _totalBalance += double.parse(items.data![i].pending.toString());

              salesData.add(
                  sales_filter.Data(
                      id: item.id,
                      outletName: item.outletName,
                      outletLocation: item.outletLocation,
                      productDetails: item.productDetails,
                      outletNumber: item.outletNumber,
                      outletStoreId: item.outletStoreId,
                      shift: item.shift,
                      total: item.total,
                      cash: item.cash,
                      date: item.date,
                      balance: items.data![i].pending,
                      updated: item.updated,
                      created: item.created
                  )
              );

            }

          }

        }

      }

      salesData.sort((sales_filter.Data a,sales_filter.Data b) => double.parse(a.balance.toString()).compareTo(double.parse(b.balance.toString())));

      emit(SalesProductSuccessState(
          items: sales_filter.SalesFilterModel(
            data: salesData.reversed.toList()
          )
      ));

    }catch(e){

      emit(SalesProductErrorState(
          message: e.toString()
      ));

    }

  }

  FutureOr<void> _searchSalesProductEvent(SearchSalesProductEvent event, Emitter<SalesState> emit) async {

    try{

      final SalesProductSuccessState currentState = state as SalesProductSuccessState;

      final List<sales_filter.Data> response = currentState.items.data as List<sales_filter.Data>;

      response.retainWhere((sales_filter.Data data){

        final String name = data.outletName!.toString().toLowerCase();
        final bool nameMatches = name.contains(event.keyword.toLowerCase());

        if (nameMatches == true) {

          return true;

        }

        if (event.keyword.isEmpty) {

          return false;

        }

        return false;

      });

      response.sort((sales_filter.Data a,sales_filter.Data b) => double.parse(a.balance.toString()).compareTo(double.parse(b.balance.toString())));

      emit(SalesProductSuccessState(
          items: sales_filter.SalesFilterModel(
              data: response.reversed.toList()
          )
      ));

    }catch(e){

      emit(SalesProductErrorState(
          message: e.toString()
      ));

    }

  }

}