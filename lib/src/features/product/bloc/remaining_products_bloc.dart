import 'dart:async';

import 'package:ae_indent/src/features/product/bloc/remaining_products_event.dart';
import 'package:ae_indent/src/features/product/bloc/remaining_products_state.dart';
import 'package:ae_indent/src/features/product/repository/remaining_product_repository.dart';
import 'package:ae_indent/src/models/remaining_products_model.dart';
import 'package:bloc/bloc.dart';

class RemainingProductBloc extends Bloc<RemainingProductEvent,RemainingProductState>{

  final RemainingProductRepository _productRepository = RemainingProductRepository();

  RemainingProductBloc() : super(RemainingProductInitialState()){
    on<RemainingProductsInitialFetchEvent>(_productInitialFetchEvent);
    // on<AddProductEvent>(_addProductEvent);
  }

  FutureOr<void> _productInitialFetchEvent(RemainingProductsInitialFetchEvent event, Emitter<RemainingProductState> emit) async {

    emit(RemainingProductLoadingState());

    final RemainingProductsModel items = await _productRepository.fetchProducts(event.date);

    emit(RemainingProductSuccessState(items: items));

  }

  // FutureOr<void> _addProductEvent(AddProductEvent event, Emitter<ProductState> emit) async {
  //
  //   emit(AddProductLoadingState());
  //
  //   final AddProductResponse response = await _productRepository.addProduct(
  //       data: event.data
  //   );
  //
  //   if(bool.parse(response.status.toString()) == true){
  //
  //     emit(AddProductSuccessState());
  //     emit(SuccessNavigationState());
  //
  //   }else{
  //
  //     emit(AddProductErrorState());
  //     emit(FailureToastState());
  //
  //   }
  //
  // }
  //
  // FutureOr<void> _deleteProductEvent(DeleteProductEvent event, Emitter<ProductState> emit) async {
  //
  //   emit(DeleteProductLoadingState());
  //
  //   final DeleteProductResponseModel response = await _productRepository.deleteProduct(
  //       id: event.id
  //   );
  //
  //   // log(response.status.toString());
  //
  //   // if(bool.parse(response.status.toString().toLowerCase()) == true){
  //
  //   emit(DeleteProductSuccessState());
  //   emit(SuccessNavigationState());
  //
  //   // }else{
  //
  //   // emit(DeleteOutletErrorState());
  //   // emit(FailureToastState());
  //
  //   // }
  //
  // }

}