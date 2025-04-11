import 'dart:async';

import 'package:ae_indent/src/features/product/bloc/remaining_products_event.dart';
import 'package:ae_indent/src/features/product/bloc/remaining_products_state.dart';
import 'package:ae_indent/src/features/product/repository/remaining_product_repository.dart';
import 'package:ae_indent/src/models/api_models/remaining_products_data_model.dart';
import 'package:ae_indent/src/utils/date_format.dart';
import 'package:bloc/bloc.dart';

class RemainingProductsBloc extends Bloc<RemainingProductsEvent,RemainingProductsState>{

  final RemainingProductRepository _productRepository = RemainingProductRepository();

  RemainingProductsBloc() : super(RemainingProductsInitialState()){
    on<RemainingProductsInitialFetchEvent>(_productInitialFetchEvent);
    on<FetchRemainingProductEvent>(_fetchRemainingProductEvent);
  }

  DateTime _chosenDate = DateTime.now();
  int _shift = 1;

  DateTime get chosenDate => _chosenDate;
  int get shift => _shift;

  FutureOr<void> _fetchRemainingProductEvent(FetchRemainingProductEvent event, Emitter<RemainingProductsState> emit) async {

    emit(RemainingProductsLoadingState());

    _chosenDate = event.date;
    _shift = event.shift;

    final RemainingProductsDataModel items = await _productRepository.fetchProducts(DateFormat.changeDateFormat(event.date.toString().split(' ').first), event.shift.toString(), event.empId);

    emit(RemainingProductsSuccessState(items: items));

  }

  FutureOr<void> _productInitialFetchEvent(RemainingProductsInitialFetchEvent event, Emitter<RemainingProductsState> emit) async {

    emit(RemainingProductsLoadingState());

    final RemainingProductsDataModel items = await _productRepository.fetchProducts(event.date, event.shift, event.empId);

    emit(RemainingProductsSuccessState(items: items));

  }

}