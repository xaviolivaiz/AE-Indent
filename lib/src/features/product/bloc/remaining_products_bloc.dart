import 'dart:async';

import 'package:ae_indent/src/features/employee/repository/employee_repository.dart';
import 'package:ae_indent/src/features/product/bloc/remaining_products_event.dart';
import 'package:ae_indent/src/features/product/bloc/remaining_products_state.dart';
import 'package:ae_indent/src/features/product/repository/remaining_product_repository.dart';
import 'package:ae_indent/src/models/api_models/email_user_data_model.dart';
import 'package:ae_indent/src/models/api_models/remaining_products_data_model.dart';
import 'package:ae_indent/src/models/api_models/remaining_stocks_data_model.dart' as stocks_model;
import 'package:ae_indent/src/utils/date_format.dart';
import 'package:bloc/bloc.dart';

class RemainingProductsBloc extends Bloc<RemainingProductsEvent,RemainingProductsState>{

  final RemainingProductRepository _productRepository = RemainingProductRepository();
  final EmployeeRepository _employeeRepository = EmployeeRepository();

  RemainingProductsBloc() : super(RemainingProductsInitialState()){
    on<RemainingProductsInitialFetchEvent>(_productInitialFetchEvent);
    on<FetchRemainingProductEvent>(_fetchRemainingProductEvent);
    on<SearchRemainingProductEvent>(_searchRemainingProductEvent);
    on<RemainingStocksInitialFetchEvent>(_remainingStocksInitialFetchEvent);
  }

  DateTime _chosenDate = DateTime.now();
  int _shift = 1;
  String _ownerId = '';

  DateTime get chosenDate => _chosenDate;
  int get shift => _shift;
  String get ownerId => _ownerId;

  FutureOr<void> _fetchRemainingProductEvent(FetchRemainingProductEvent event, Emitter<RemainingProductsState> emit) async {

    emit(RemainingProductsLoadingState());

    _chosenDate = event.date;
    _shift = event.shift;

    final RemainingProductsDataModel items = await _productRepository.fetchProducts(DateFormat.changeDateFormat(event.date.toString().split(' ').first), event.shift.toString(), event.empId);

    emit(RemainingProductsSuccessState(items: items));

  }

  FutureOr<void> _productInitialFetchEvent(RemainingProductsInitialFetchEvent event, Emitter<RemainingProductsState> emit) async {

    emit(RemainingProductsLoadingState());

    try{

      await _employeeRepository.fetchUserDataByEmail(event.assignedEmail).then((EmailUserDataModel value) async{

        _ownerId = value.empId.toString();

        final RemainingProductsDataModel items = await _productRepository.fetchProducts(event.date, event.shift, event.empId);

        emit(RemainingProductsSuccessState(
            items: items
        ));

      }).onError((Object? err, StackTrace trace){

        emit(RemainingProductsErrorState(
            message: err.toString()
        ));

      });

    }catch(e){

      emit(RemainingProductsErrorState(
          message: e.toString()
      ));
    //     ///..................................................c
    }

  }

  FutureOr<void> _searchRemainingProductEvent(SearchRemainingProductEvent event, Emitter<RemainingProductsState> emit) async {

    emit(RemainingProductsLoadingState());

    _chosenDate = event.date;
    _shift = event.shift;

    await _productRepository.fetchProducts(DateFormat.changeDateFormat(event.date.toString().split(' ').first), event.shift.toString(), event.empId).then((RemainingProductsDataModel value){

      _ownerId = _ownerId;

      value.data!.retainWhere((Data data){

        final String name = data.productName!.toLowerCase();
        final bool nameMatches = name.contains(event.keyword);

        if (nameMatches == true) {

          return true;

        }

        if (event.keyword.isEmpty) {

          return false;

        }

        return false;

      });

      emit(RemainingProductsSuccessState(items: value));

    }).onError((Object? error, StackTrace stackTrace){

      emit(RemainingProductsErrorState(
          message: error.toString()
      ));

    });

  }

  FutureOr<void> _remainingStocksInitialFetchEvent(RemainingStocksInitialFetchEvent event, Emitter<RemainingProductsState> emit) async {

    emit(RemainingStocksLoadingState());

    try{

      final stocks_model.RemainingStocksDataModel items = await _productRepository.fetchStocks(event.empId);

      emit(RemainingStocksSuccessState(
          items: items
      ));

    }catch(e){

      emit(RemainingStocksErrorState(
          message: e.toString()
      ));

    }

  }

}