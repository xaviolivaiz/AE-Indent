import 'dart:async';

import 'package:ae_indent/src/features/product/bloc/product_event.dart';
import 'package:ae_indent/src/features/product/bloc/product_state.dart';
import 'package:ae_indent/src/features/product/repo/product_repository.dart';
import 'package:ae_indent/src/models/outlet_product_data_model.dart';
import 'package:ae_indent/src/models/product_data_model.dart';
import 'package:bloc/bloc.dart';

class ProductBloc extends Bloc<ProductEvent,ProductState>{

  double oneLitre = 0;
  double halfLitre = 0;
  int productsCount = 0;
  double totalPrice = 0;

  ProductBloc() : super(ProductInitialState()){
    on<ProductInitialFetchEvent>(_productInitialFetchEvent);
    on<AddProductEvent>(_addProductEvent);
    on<UpdateProductEvent>(_updateProductEvent);
    on<DeleteProductEvent>(_deleteProductEvent);
    on<SearchedOutletProductEvent>(_searchedFetchEvent);
    on<SearchProductEvent>(_searchedProduct);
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

  FutureOr<void> _searchedFetchEvent(SearchedOutletProductEvent event, Emitter<ProductState> emit) async {

    emit(SearchedOutletProductLoadingState());

    final List<OutletProductsDataModel> items = await ProductRepository.fetchSearchedOutletProducts(storeName: event.storeName);

    int oneLitreCount = 0;
    int halfLitreCount = 0;

    for(int i=0 ; i<items.length; i++){

      if(items[i].productQuantity.toString() == '1'){

        oneLitreCount += 1;

      }else if(items[i].productQuantity.toString() == '1/2'){

        halfLitreCount += 1;

      }

      productsCount += 1;
      totalPrice += double.parse(items[i].productPrice.toString());

    }

    oneLitre = double.parse(oneLitreCount.toString());
    halfLitre = double.parse(halfLitreCount.toString());

    emit(SearchedOutletProductSuccessState(items: items));

  }

  FutureOr<void> _searchedProduct(SearchProductEvent event, Emitter<ProductState> emit) async {

    SearchedProductLoadingState();

    await ProductRepository.fetchProducts().then((List<ProductDataModel> value){

      value.retainWhere((ProductDataModel data){

        final String quantity = data.quantity.toString();
        final bool quantityMatches = quantity.contains(event.text);

        if (quantityMatches == true) {

          return true;

        }

        if (event.text.isEmpty) {

          return false;

        }

        return false;

      });

      emit(SearchedProductSuccessState(items: value));

    }).onError((Object? error, StackTrace stackTrace){

      emit(SearchedProductErrorState(
          message: error.toString()
      ));

    });

  }

}