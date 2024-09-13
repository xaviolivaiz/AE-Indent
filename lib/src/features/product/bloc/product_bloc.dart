import 'dart:async';

import 'package:ae_indent/src/features/product/bloc/product_event.dart';
import 'package:ae_indent/src/features/product/bloc/product_state.dart';
import 'package:ae_indent/src/features/product/repository/product_repository.dart';
import 'package:ae_indent/src/models/add_load_product_response_model.dart';
import 'package:ae_indent/src/models/add_product_response.dart';
import 'package:ae_indent/src/models/category_data_model.dart';
import 'package:ae_indent/src/models/delete_product_response_model.dart';
import 'package:ae_indent/src/models/products_data_model.dart';
import 'package:bloc/bloc.dart';

class ProductBloc extends Bloc<ProductEvent,ProductState>{

  final ProductRepository _productRepository = ProductRepository();

  ProductBloc() : super(ProductInitialState()){
    on<ProductsInitialFetchEvent>(_productInitialFetchEvent);
    on<AddProductEvent>(_addProductEvent);
    on<DeleteProductEvent>(_deleteProductEvent);
    on<CategoryInitialFetchEvent>(_categoryInitialFetchEvent);
    on<AddLoadProductEvent>(_addLoadProductEvent);
  }

  FutureOr<void> _productInitialFetchEvent(ProductsInitialFetchEvent event, Emitter<ProductState> emit) async {

    emit(ProductLoadingState());

    final ProductsDataModel items = await _productRepository.fetchProducts();

    emit(ProductSuccessState(items: items));

  }

  FutureOr<void> _addProductEvent(AddProductEvent event, Emitter<ProductState> emit) async {

    emit(AddProductLoadingState());

    final AddProductResponse response = await _productRepository.addProduct(
        data: event.data
    );

    if(bool.parse(response.status.toString()) == true){

      emit(AddProductSuccessState());
      emit(SuccessNavigationState());

    }else{

      emit(AddProductErrorState());
      emit(FailureToastState());

    }

  }

  FutureOr<void> _deleteProductEvent(DeleteProductEvent event, Emitter<ProductState> emit) async {

    emit(DeleteProductLoadingState());

    final DeleteProductResponseModel response = await _productRepository.deleteProduct(
        id: event.id
    );

    // log(response.status.toString());

    // if(bool.parse(response.status.toString().toLowerCase()) == true){

    emit(DeleteProductSuccessState());
    emit(SuccessNavigationState());

    // }else{

    // emit(DeleteOutletErrorState());
    // emit(FailureToastState());

    // }

  }

  FutureOr<void> _categoryInitialFetchEvent(CategoryInitialFetchEvent event, Emitter<ProductState> emit) async {

    emit(CategoryLoadingState());

    final CategoryDataModel items = await _productRepository.fetchCategories();

    emit(CategorySuccessState(items: items));

  }

  FutureOr<void> _addLoadProductEvent(AddLoadProductEvent event, Emitter<ProductState> emit) async {

    emit(AddLoadProductLoadingState());

    final AddLoadProductResponseModel response = await _productRepository.addLoadProduct(
        data: event.data
    );

    if(bool.parse(response.status.toString()) == true){

      emit(AddLoadProductSuccessState());
      emit(SuccessNavigationState());

    }else{

      emit(AddLoadProductErrorState());
      emit(FailureToastState());

    }

  }

}