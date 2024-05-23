import 'dart:async';

import 'package:ae_indent/src/features/product/bloc/product_event.dart';
import 'package:ae_indent/src/features/product/bloc/product_state.dart';
import 'package:ae_indent/src/features/product/repo/product_repository.dart';
import 'package:ae_indent/src/models/product_data_model.dart';
import 'package:bloc/bloc.dart';

class ProductBloc extends Bloc<ProductEvent,ProductState>{

  ProductBloc() : super(ProductInitialState()){
    on<ProductInitialFetchEvent>(_productInitialFetchEvent);
    on<AddProductEvent>(_addProductEvent);
    on<UpdateProductEvent>(_updateProductEvent);
    on<DeleteProductEvent>(_deleteProductEvent);
  }

  FutureOr<void> _productInitialFetchEvent(ProductInitialFetchEvent event, Emitter<ProductState> emit) async {

    emit(ProductLoadingState());

    final List<ProductDataModel> items = await ProductRepository.fetchProducts();

    emit(ProductSuccessState(items: items));

  }

  FutureOr<void> _addProductEvent(AddProductEvent event, Emitter<ProductState> emit) async {

    emit(AddProductLoadingState());

    final bool status = await ProductRepository.addProducts(id: event.docId, data: event.data);

    if(status){

      emit(AddProductSuccessState());

    }else{

      emit(AddProductErrorState());

    }

  }

  FutureOr<void> _updateProductEvent(UpdateProductEvent event, Emitter<ProductState> emit) async {

    emit(UpdateProductLoadingState());

    final bool status = await ProductRepository.updateProducts(id: event.docId, data: event.data);

    if(status){

      emit(UpdateProductSuccessState());

    }else{

      emit(UpdateProductErrorState());

    }

  }

  FutureOr<void> _deleteProductEvent(DeleteProductEvent event, Emitter<ProductState> emit) async {

    emit(DeleteProductLoadingState());

    final bool status = await ProductRepository.deleteProduct(id: event.docId);

    if(status){

      emit(DeleteProductSuccessState());

    }else{

      emit(DeleteProductErrorState());

    }

  }

}