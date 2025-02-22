import 'dart:async';

import 'package:ae_indent/src/features/product/bloc/remaining_products_event.dart';
import 'package:ae_indent/src/features/product/bloc/remaining_products_state.dart';
import 'package:ae_indent/src/features/product/repository/remaining_product_repository.dart';
import 'package:ae_indent/src/models/api_models/remaining_products_data_model.dart';
import 'package:bloc/bloc.dart';

class RemainingProductsBloc extends Bloc<RemainingProductsEvent,RemainingProductsState>{

  final RemainingProductRepository _productRepository = RemainingProductRepository();

  RemainingProductsBloc() : super(RemainingProductsInitialState()){
    on<RemainingProductsInitialFetchEvent>(_productInitialFetchEvent);
    on<DatePickedEvent>(_datePickedEvent);
  }

  DateTime _chosenDate = DateTime.now();
  DateTime get chosenDate => _chosenDate;

  FutureOr<void> _datePickedEvent(DatePickedEvent event, Emitter<RemainingProductsState> emit) async {

    _chosenDate = event.dateTime;

    emit(DateSelectedState());

  }

  FutureOr<void> _productInitialFetchEvent(RemainingProductsInitialFetchEvent event, Emitter<RemainingProductsState> emit) async {

    emit(RemainingProductsLoadingState());

    final RemainingProductsDataModel items = await _productRepository.fetchProducts(event.date, event.shift, event.empId);

    emit(RemainingProductsSuccessState(items: items));

  }

}